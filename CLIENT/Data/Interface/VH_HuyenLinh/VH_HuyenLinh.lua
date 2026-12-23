







local UI_HL = 201811181
local SC_HL = 892940
local MD_BST, MD_TT, SO_BG = 860, 868, 10
local ITEM0 = 38009100
local SO_O = 20
local MAU_DUNG, MAU_SAI = "#G", "#cff0000"
local TEN_Q = {"VÕn Tßþng", "M§u", "Ðinh", "Bính", "„t", "Giáp", "Chí Tôn"}
local TEN_Q_CAN = {"Không", "M§u", "Ðinh", "Bính", "„t", "Giáp", "Chí Tôn"}


VH_HL_BANG = {
	[0] = {"Yêu Quái Thö", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader8 image:PetHeader8_20", 1, 4, 0, 0, 62000, 5670},
	[1] = {"Chiêu Tài C¦m H°", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader8 image:PetHeader8_17", 3, 7, 4, 8, 31308, 5609},
	[3] = {"Niên", "#G[Phong Cách Bình Minh]", "set:PetHeader8 image:PetHeader8_23", 3, 4, 0, 0, 48273, 5704},
	[4] = {"Niên", "#B[Phong Cách Dao Änh H°ng]", "set:PetHeader8 image:PetHeader8_24", 3, 4, 0, 0, 62004, 5705},
	[5] = {"Niên", "#B[Phong Cách Thß½ng Lãng Nhai]", "set:PetHeader8 image:PetHeader8_25", 3, 4, 0, 0, 62005, 5706},
	[6] = {"Niên", "#B[Phong Cách Ch¦m Hoàng Lß½ng]", "set:PetHeader9 image:PetHeader9_1", 3, 4, 0, 0, 62006, 5707},
	[7] = {"Niên", "#B[Phong Cách Thu Thüy Kiªm]", "set:PetHeader9 image:PetHeader9_2", 3, 4, 0, 0, 62007, 5708},
	[8] = {"Niên", "#B[Phong Cách Phong Ba Kh·i]", "set:PetHeader9 image:PetHeader9_3", 3, 4, 0, 0, 62008, 5709},
	[9] = {"Niên", "#cbe38ff[Phong Cách Tiêu Long Ngâm]", "set:PetHeader9 image:PetHeader9_4", 1, 4, 0, 0, 62009, 5710},
	[10] = {"Niên", "#cbe38ff[Tiêu Long Ngâm-HÕn Ð¸nh Nåm M¾i]", "set:PetHeader9 image:PetHeader9_5", 1, 4, 0, 0, 62010, 5711},
	[11] = {"Niên", "#cbe38ff[Phong Cách Côn Phøng Âm]", "set:PetHeader9 image:PetHeader9_6", 1, 4, 0, 0, 62011, 5712},
	[12] = {"Niên", "#cbe38ff[Côn Phøng Âm-HÕn Ð¸nh Nåm M¾i]", "set:PetHeader9 image:PetHeader9_7", 1, 4, 0, 0, 62012, 5718},
	[13] = {"Ma Hát LÕc", "#cbe38ff[Phong Cách ÐoÕn Ki«u Tình]", "set:PetHeader9 image:PetHeader9_11", 1, 4, 0, 0, 62013, 5834},
	[14] = {"Thái BÕch Lµc Linh", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader9 image:PetHeader9_10", 1, 4, 0, 0, 34484, 5829},
	[15] = {"Thái BÕch Lµc Linh", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader9 image:PetHeader9_10", 1, 4, 0, 0, 34495, 5830},
	[16] = {"Thái BÕch Lµc Linh", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader9 image:PetHeader9_10", 1, 4, 0, 0, 34506, 5831},
	[17] = {"Thái BÕch Lµc Linh", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader9 image:PetHeader9_10", 1, 4, 0, 0, 34517, 5832},
	[18] = {"Thái BÕch Lµc Linh", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader9 image:PetHeader9_10", 1, 4, 0, 0, 34528, 5833},
	[27] = {"Thái Bình Th¶i T¡c", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader9 image:PetHeader9_12", 1, 4, 0, 0, 34531, 5925},
	[28] = {"Thái Bình Th¶i T¡c", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader9 image:PetHeader9_12", 1, 4, 0, 0, 34532, 5926},
	[29] = {"Thái Bình Th¶i T¡c", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader9 image:PetHeader9_12", 1, 4, 0, 0, 34543, 5927},
	[30] = {"Thái Bình Th¶i T¡c", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader9 image:PetHeader9_12", 1, 4, 0, 0, 34554, 5928},
	[31] = {"Thái Bình Th¶i T¡c", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader9 image:PetHeader9_12", 1, 4, 0, 0, 34565, 5929},
	[32] = {"Thái Bình Th¶i T¡c", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader9 image:PetHeader9_12", 1, 4, 0, 0, 34576, 5930},
	[33] = {"Thái Bình Th¶i T¡c", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader9 image:PetHeader9_12", 1, 4, 0, 0, 34587, 5931},
	[34] = {"Thái Bình Th¶i T¡c", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader9 image:PetHeader9_12", 1, 4, 0, 0, 34598, 5932},
	[35] = {"Thiên „t Quý Nhân", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader9 image:PetHeader9_13", 1, 4, 0, 0, 34601, 5934},
	[36] = {"Thiên „t Quý Nhân", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader9 image:PetHeader9_13", 1, 4, 0, 0, 34602, 5935},
	[37] = {"Thiên „t Quý Nhân", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader9 image:PetHeader9_13", 1, 4, 0, 0, 34613, 5936},
	[38] = {"Thiên „t Quý Nhân", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader9 image:PetHeader9_13", 1, 4, 0, 0, 34624, 5937},
	[39] = {"Thiên „t Quý Nhân", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader9 image:PetHeader9_13", 1, 4, 0, 0, 34635, 5938},
	[40] = {"Thiên „t Quý Nhân", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader9 image:PetHeader9_13", 1, 4, 0, 0, 34646, 5939},
	[41] = {"Thiên „t Quý Nhân", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader9 image:PetHeader9_13", 1, 4, 0, 0, 34657, 5940},
	[42] = {"Thiên „t Quý Nhân", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader9 image:PetHeader9_13", 1, 4, 0, 0, 34668, 5941},
	[43] = {"Bång Yêu", "#W[Phong Cách Thß¶ng]", "set:FightNPCHeader8 image:FightNPCHeader8_1", 1, 5, 0, 0, 25001, 2352},
	[44] = {"Tôn MÛ MÛ", "#W[Phong Cách Thß¶ng]", "set:FightNPCHeader8 image:FightNPCHeader8_5", 1, 5, 0, 0, 25011, 2353},
	[45] = {"Thü Lînh Thüy T£c", "#W[Phong Cách Thß¶ng]", "set:FightNPCHeader8 image:FightNPCHeader8_11", 1, 5, 0, 0, 25021, 2355},
	[46] = {"T¥n Vß½ng", "#W[Phong Cách Thß¶ng]", "set:FightNPCHeader9 image:FightNPCHeader9_21", 1, 5, 0, 0, 25351, 2354},
	[47] = {"Vi­n C± KÏ H°n", "#W[Phong Cách Thß¶ng]", "set:FightNPCHeader3 image:FightNPCHeader3_4", 1, 5, 0, 0, 25361, 2356},
	[48] = {"Cáp ÐÕi Bá", "#W[Phong Cách Thß¶ng]", "set:FightNPCHeader9 image:FightNPCHeader9_16", 1, 5, 0, 0, 25411, 2351},
	[49] = {"Công Tôn Thánh", "#W[Phong Cách Thß¶ng]", "set:PetHeader5 image:PetHeader5_9", 1, 5, 0, 0, 25002, 2736},
	[50] = {"Lâm Sung", "#W[Phong Cách Thß¶ng]", "set:PetHeader5 image:PetHeader5_16", 1, 5, 0, 0, 25012, 2743},
	[51] = {"Lß Quân D§t", "#W[Phong Cách Thß¶ng]", "set:PetHeader5 image:PetHeader5_11", 1, 5, 0, 0, 25022, 2738},
	[52] = {"Quan Th¸nh", "#W[Phong Cách Thß¶ng]", "set:PetHeader5 image:PetHeader5_10", 1, 5, 0, 0, 25352, 2737},
	[53] = {"T¯ng Khß½ng", "#W[Phong Cách Thß¶ng]", "set:PetHeader5 image:PetHeader5_14", 1, 5, 0, 0, 25362, 2741},
	[54] = {"L² Chí Sinh", "#W[Phong Cách Thß¶ng]", "set:PetHeader5 image:PetHeader5_20", 1, 5, 0, 0, 25412, 2747},
	[55] = {"Ma Hát LÕc", "#cbe38ff[Phong Cách Khúc CßÞi HÕc]", "set:PetHeader9 image:PetHeader9_14", 1, 4, 0, 0, 62055, 6063},
	[56] = {"Di®u Pháp Ti¬u Tång", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader9 image:PetHeader9_16", 1, 4, 0, 0, 34681, 6073},
	[57] = {"Di®u Pháp Ti¬u Tång", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader9 image:PetHeader9_17", 1, 4, 0, 0, 34682, 6074},
	[58] = {"Di®u Pháp Ti¬u Tång", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader9 image:PetHeader9_18", 1, 4, 0, 0, 34693, 6075},
	[59] = {"Di®u Pháp Ti¬u Tång", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader9 image:PetHeader9_19", 1, 4, 0, 0, 34704, 6076},
	[60] = {"Di®u Pháp Ti¬u Tång", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader9 image:PetHeader9_20", 1, 4, 0, 0, 34715, 6077},
	[61] = {"Di®u Pháp Ti¬u Tång", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader9 image:PetHeader9_21", 1, 4, 0, 0, 34726, 6078},
	[62] = {"Di®u Pháp Ti¬u Tång", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader9 image:PetHeader9_22", 1, 4, 0, 0, 34737, 6079},
	[63] = {"Di®u Pháp Ti¬u Tång", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader9 image:PetHeader9_23", 1, 4, 0, 0, 34748, 6080},
	[64] = {"Bích Tiêu Kim Lân", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader9 image:PetHeader9_24", 1, 4, 0, 0, 62064, 6196},
	[65] = {"Bát Cñc Giám Binh", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_1", 1, 4, 0, 0, 62065, 6219},
	[66] = {"TÑ Häi Ch¤p Minh", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader9 image:PetHeader9_25", 1, 4, 0, 0, 62066, 6220},
	[67] = {"Nguyên Hanh Minh Tñ", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader10 image:PetHeader10_2", 1, 4, 0, 0, 34751, 6351},
	[68] = {"Nguyên Hanh Minh Tñ", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader10 image:PetHeader10_2", 1, 4, 0, 0, 34752, 6352},
	[69] = {"Nguyên Hanh Minh Tñ", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader10 image:PetHeader10_2", 1, 4, 0, 0, 34763, 6353},
	[70] = {"Nguyên Hanh Minh Tñ", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader10 image:PetHeader10_2", 1, 4, 0, 0, 34774, 6354},
	[71] = {"Nguyên Hanh Minh Tñ", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader10 image:PetHeader10_2", 1, 4, 0, 0, 34785, 6355},
	[72] = {"Nguyên Hanh Minh Tñ", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_2", 1, 4, 0, 0, 34796, 6356},
	[73] = {"Nguyên Hanh Minh Tñ", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_2", 1, 4, 0, 0, 34807, 6357},
	[74] = {"Nguyên Hanh Minh Tñ", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_2", 1, 4, 0, 0, 34818, 6358},
	[75] = {"Hòa Trinh Tiên B°ng", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader10 image:PetHeader10_3", 1, 4, 0, 0, 34821, 6360},
	[76] = {"Hòa Trinh Tiên B°ng", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader10 image:PetHeader10_3", 1, 4, 0, 0, 34822, 6361},
	[77] = {"Hòa Trinh Tiên B°ng", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader10 image:PetHeader10_3", 1, 4, 0, 0, 34833, 6362},
	[78] = {"Hòa Trinh Tiên B°ng", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader10 image:PetHeader10_3", 1, 4, 0, 0, 34844, 6363},
	[79] = {"Hòa Trinh Tiên B°ng", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader10 image:PetHeader10_3", 1, 4, 0, 0, 34855, 6364},
	[80] = {"Hòa Trinh Tiên B°ng", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_3", 1, 4, 0, 0, 34866, 6365},
	[81] = {"Hòa Trinh Tiên B°ng", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_3", 1, 4, 0, 0, 34877, 6366},
	[82] = {"Hòa Trinh Tiên B°ng", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_3", 1, 4, 0, 0, 34888, 6367},
	[83] = {"Tuyªt Nhiêm Quäi „n", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_6", 1, 4, 0, 0, 49886, 6408},
	[84] = {"Khuê Tinh „n Nguy®t", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_4", 1, 4, 0, 0, 62084, 6406},
	[85] = {"C¥m Tâm Vø M¤n", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_5", 1, 4, 0, 0, 62085, 6407},
	[86] = {"Kim Giáp Bá Linh", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_7", 1, 4, 0, 0, 62086, 6409},
	[87] = {"Ma Hát LÕc", "#cbe38ff[Phong Cách Lan Nhßþc Mµng]", "set:PetHeader10 image:PetHeader10_8", 1, 4, 0, 0, 62087, 6412},
	[88] = {"Løc Hþp Lång Quang", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_9", 1, 4, 0, 0, 62088, 6485},
	[89] = {"Chúc Dçn Thß½ng Minh", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader10 image:PetHeader10_10", 1, 4, 0, 0, 34891, 6504},
	[90] = {"Chúc Dçn Thß½ng Minh", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader10 image:PetHeader10_10", 1, 4, 0, 0, 34892, 6505},
	[91] = {"Chúc Dçn Thß½ng Minh", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader10 image:PetHeader10_10", 1, 4, 0, 0, 34903, 6506},
	[92] = {"Chúc Dçn Thß½ng Minh", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader10 image:PetHeader10_10", 1, 4, 0, 0, 34914, 6507},
	[93] = {"Chúc Dçn Thß½ng Minh", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader10 image:PetHeader10_10", 1, 4, 0, 0, 34925, 6508},
	[94] = {"Chúc Dçn Thß½ng Minh", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_10", 1, 4, 0, 0, 34936, 6509},
	[95] = {"Chúc Dçn Thß½ng Minh", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_10", 1, 4, 0, 0, 34947, 6510},
	[96] = {"Chúc Dçn Thß½ng Minh", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_10", 1, 4, 0, 0, 34958, 6511},
	[97] = {"Chiêu Minh Quy Khß", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader10 image:PetHeader10_11", 1, 4, 0, 0, 34961, 6513},
	[98] = {"Chiêu Minh Quy Khß", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader10 image:PetHeader10_11", 1, 4, 0, 0, 34962, 6514},
	[99] = {"Chiêu Minh Quy Khß", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader10 image:PetHeader10_11", 1, 4, 0, 0, 34973, 6515},
	[100] = {"Chiêu Minh Quy Khß", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader10 image:PetHeader10_11", 1, 4, 0, 0, 34984, 6516},
	[101] = {"Chiêu Minh Quy Khß", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader10 image:PetHeader10_11", 1, 4, 0, 0, 34995, 6517},
	[102] = {"Chiêu Minh Quy Khß", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_11", 1, 4, 0, 0, 35006, 6518},
	[103] = {"Chiêu Minh Quy Khß", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_11", 1, 4, 0, 0, 35017, 6519},
	[104] = {"Chiêu Minh Quy Khß", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_11", 1, 4, 0, 0, 35028, 6520},
	[105] = {"Công Phu Manh H±", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_12", 1, 4, 0, 0, 50367, 6534},
	[106] = {"Bách Biªn Hùng Miêu", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader10 image:PetHeader10_15", 1, 4, 0, 0, 35241, 6595},
	[107] = {"Bách Biªn Hùng Miêu", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader10 image:PetHeader10_15", 1, 4, 0, 0, 35242, 6596},
	[108] = {"Bách Biªn Hùng Miêu", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader10 image:PetHeader10_15", 1, 4, 0, 0, 35253, 6597},
	[109] = {"Bách Biªn Hùng Miêu", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader10 image:PetHeader10_15", 1, 4, 0, 0, 35264, 6598},
	[110] = {"Bách Biªn Hùng Miêu", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader10 image:PetHeader10_15", 1, 4, 0, 0, 35275, 6599},
	[111] = {"Bách Biªn Hùng Miêu", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_15", 1, 4, 0, 0, 35286, 6600},
	[112] = {"Bách Biªn Hùng Miêu", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_15", 1, 4, 0, 0, 35297, 6601},
	[113] = {"Bách Biªn Hùng Miêu", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_15", 1, 4, 0, 0, 35308, 6602},
	[114] = {"Ti«m Miêu V§t Døng", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_16", 1, 4, 0, 0, 62114, 6690},
	[115] = {"Ma Hát LÕc", "#cbe38ff[Phong Cách Dao V÷ng Nguy®t]", "set:PetHeader10 image:PetHeader10_18", 1, 4, 0, 0, 62115, 6691},
	[116] = {"Phá Tr§n Tß¾ng H°n", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_17", 1, 4, 0, 0, 35356, 6717},
	[117] = {"Phá Tr§n Tß¾ng H°n", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_17", 1, 4, 0, 0, 35367, 6718},
	[118] = {"Phá Tr§n Tß¾ng H°n", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_17", 1, 4, 0, 0, 35378, 6719},
	[119] = {"Phá Tr§n Tß¾ng H°n", "#cbe38ff[Phong Cách Quán CØu Tiêu]]", "set:PetHeader10 image:PetHeader10_17", 1, 4, 0, 0, 62119, 6720},
	[120] = {"Th§p Phß½ng MÕnh Chß½ng", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_19", 1, 4, 0, 0, 62120, 6767},
	[121] = {"Huy«n Lång Nguyên Quân", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader10 image:PetHeader10_20", 1, 4, 0, 0, 35381, 6786},
	[122] = {"Huy«n Lång Nguyên Quân", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader10 image:PetHeader10_20", 1, 4, 0, 0, 35382, 6787},
	[123] = {"Huy«n Lång Nguyên Quân", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader10 image:PetHeader10_20", 1, 4, 0, 0, 35393, 6788},
	[124] = {"Huy«n Lång Nguyên Quân", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader10 image:PetHeader10_20", 1, 4, 0, 0, 35404, 6789},
	[125] = {"Huy«n Lång Nguyên Quân", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader10 image:PetHeader10_20", 1, 4, 0, 0, 35415, 6790},
	[126] = {"Huy«n Lång Nguyên Quân", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_20", 1, 4, 0, 0, 35426, 6791},
	[127] = {"Huy«n Lång Nguyên Quân", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_20", 1, 4, 0, 0, 35437, 6792},
	[128] = {"Huy«n Lång Nguyên Quân", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_20", 1, 4, 0, 0, 35448, 6793},
	[129] = {"Thiên Cñc Th¥n Quân", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader10 image:PetHeader10_21", 1, 4, 0, 0, 35451, 6795},
	[130] = {"Thiên Cñc Th¥n Quân", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader10 image:PetHeader10_21", 1, 4, 0, 0, 35452, 6796},
	[131] = {"Thiên Cñc Th¥n Quân", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader10 image:PetHeader10_21", 1, 4, 0, 0, 35463, 6797},
	[132] = {"Thiên Cñc Th¥n Quân", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader10 image:PetHeader10_21", 1, 4, 0, 0, 35474, 6798},
	[133] = {"Thiên Cñc Th¥n Quân", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader10 image:PetHeader10_21", 1, 4, 0, 0, 35485, 6799},
	[134] = {"Thiên Cñc Th¥n Quân", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_21", 1, 4, 0, 0, 35496, 6800},
	[135] = {"Thiên Cñc Th¥n Quân", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_21", 1, 4, 0, 0, 35507, 6801},
	[136] = {"Thiên Cñc Th¥n Quân", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_21", 1, 4, 0, 0, 35518, 6802},
	[137] = {"Th¯ Bát Muµi", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_22", 1, 4, 0, 0, 50549, 6812},
	[138] = {"Th¤t Thái Huy Tu¤n", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader10 image:PetHeader10_23", 1, 4, 0, 0, 35566, 6828},
	[139] = {"Th¤t Thái Huy Tu¤n", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader10 image:PetHeader10_23", 1, 4, 0, 0, 35577, 6829},
	[140] = {"Th¤t Thái Huy Tu¤n", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader10 image:PetHeader10_23", 1, 4, 0, 0, 35588, 6830},
	[141] = {"Th¤t Thái Huy Tu¤n", "#cbe38ff[Phong Cách Toàn Tinh]", "set:PetHeader10 image:PetHeader10_23", 1, 4, 0, 0, 62141, 6831},
	[142] = {"Tr¤n Ðäo Th¥n Thú", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader10 image:PetHeader10_24", 1, 4, 0, 0, 62142, 6977},
	[143] = {"Ti¬u MÛ MÛ", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader11 image:PetHeader11_4", 1, 4, 0, 0, 35674, 7026},
	[144] = {"Ti¬u MÛ MÛ", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader11 image:PetHeader11_4", 1, 4, 0, 0, 35685, 7027},
	[145] = {"Ti¬u MÛ MÛ", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_4", 1, 4, 0, 0, 35696, 7028},
	[146] = {"Ti¬u MÛ MÛ", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_4", 1, 4, 0, 0, 35707, 7029},
	[147] = {"Ti¬u MÛ MÛ", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_4", 1, 4, 0, 0, 35718, 7030},
	[148] = {"Ma Hát LÕc", "#cbe38ff[Phong Cách Phøng C¥u Hoàng]", "set:PetHeader11 image:PetHeader11_5", 1, 4, 0, 0, 62148, 7036},
	[149] = {"Loan Phøng Hòa Minh", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_6", 1, 4, 0, 0, 35766, 7141},
	[150] = {"Loan Phøng Hòa Minh", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_6", 1, 4, 0, 0, 35777, 7142},
	[151] = {"Loan Phøng Hòa Minh", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_6", 1, 4, 0, 0, 35788, 7143},
	[152] = {"Loan Phøng Hòa Minh", "#cbe38ff[Phong Cách Linh Tê]", "set:PetHeader11 image:PetHeader11_6", 1, 4, 0, 0, 62152, 7144},
	[153] = {"Phú Nguy®t Tiên Khanh", "#cbe38ff[Phong Cách Phi Thiên Hµi]", "set:PetHeader11 image:PetHeader11_8", 1, 4, 0, 0, 62153, 7339},
	[154] = {"Phú Nguy®t Tiên Khanh", "#cbe38ff[Phong Cách Dao Trì Änh]", "set:PetHeader11 image:PetHeader11_7", 1, 4, 0, 0, 62154, 7340},
	[155] = {"Ng÷c Vû Côn Âm", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader11 image:PetHeader11_10", 1, 4, 0, 0, 62155, 7369},
	[156] = {"Ph® Häi Th¥n Thú", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader11 image:PetHeader11_9", 1, 4, 0, 0, 62156, 7341},
	[157] = {"Phú Nguy®t Tiên Khanh", "#cbe38ff[Phong Cách V¤n Ðß¶ng Khúc]", "set:PetHeader11 image:PetHeader11_11", 1, 4, 0, 0, 62157, 7384},
	[158] = {"Phú Nguy®t Tiên Khanh", "#cbe38ff[Phong Cách Chiªt Quª L®nh]", "set:PetHeader11 image:PetHeader11_12", 1, 4, 0, 0, 62158, 7385},
	[159] = {"Ma Pháp Ði«m Th¯", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader11 image:PetHeader11_13", 1, 4, 0, 0, 35814, 7390},
	[160] = {"Ma Pháp Ði«m Th¯", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader11 image:PetHeader11_13", 1, 4, 0, 0, 35825, 7391},
	[161] = {"Ma Pháp Ði«m Th¯", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_13", 1, 4, 0, 0, 35836, 7392},
	[162] = {"Ma Pháp Ði«m Th¯", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_13", 1, 4, 0, 0, 35847, 7393},
	[163] = {"Ma Pháp Ði«m Th¯", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_13", 1, 4, 0, 0, 35858, 7394},
	[164] = {"Phúc Häi Long Quân", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader11 image:PetHeader11_14", 1, 4, 0, 0, 35861, 7401},
	[165] = {"Phúc Häi Long Quân", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader11 image:PetHeader11_14", 1, 4, 0, 0, 35862, 7402},
	[166] = {"Phúc Häi Long Quân", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader11 image:PetHeader11_14", 1, 4, 0, 0, 35873, 7403},
	[167] = {"Phúc Häi Long Quân", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader11 image:PetHeader11_14", 1, 4, 0, 0, 35884, 7404},
	[168] = {"Phúc Häi Long Quân", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader11 image:PetHeader11_14", 1, 4, 0, 0, 35895, 7405},
	[169] = {"Phúc Häi Long Quân", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_14", 1, 4, 0, 0, 35906, 7406},
	[170] = {"Phúc Häi Long Quân", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_14", 1, 4, 0, 0, 35917, 7407},
	[171] = {"Phúc Häi Long Quân", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_14", 1, 4, 0, 0, 35928, 7408},
	[172] = {"Tß¶ng Thøy Long Bäo", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader11 image:PetHeader11_15", 1, 4, 0, 0, 62172, 7455},
	[173] = {"Cø Phong Thánh Thú", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_16", 1, 4, 0, 0, 35976, 7437},
	[174] = {"Cø Phong Thánh Thú", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_16", 1, 4, 0, 0, 35987, 7438},
	[175] = {"Cø Phong Thánh Thú", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_16", 1, 4, 0, 0, 35998, 7439},
	[176] = {"Cø Phong Thánh Thú", "#cbe38ff[Phong Cách Lßu Thái]", "set:PetHeader11 image:PetHeader11_16", 1, 4, 0, 0, 62176, 7440},
	[177] = {"Thß½ng Long Tinh Quân", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader11 image:PetHeader11_17", 1, 4, 0, 0, 62177, 7569},
	[178] = {"Ma Hát LÕc", "#cbe38ff[Phong Cách Ý Trung Nhân]", "set:PetHeader11 image:PetHeader11_20", 1, 4, 0, 0, 62178, 7682},
	[179] = {"Bình Thiên ÐÕi Thánh", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_19", 1, 4, 0, 0, 36156, 7673},
	[180] = {"Bình Thiên ÐÕi Thánh", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_19", 1, 4, 0, 0, 36167, 7674},
	[181] = {"Bình Thiên ÐÕi Thánh", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_19", 1, 4, 0, 0, 36178, 7675},
	[182] = {"Bình Thiên ÐÕi Thánh", "#cbe38ff[Phong Cách Ðãng Phong Vân]", "set:PetHeader11 image:PetHeader11_19", 1, 4, 0, 0, 62182, 7676},
	[183] = {"Th¥n Lµc 9 Màu", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader11 image:PetHeader11_22", 1, 4, 0, 0, 62183, 7971},
	[184] = {"Thñc C¯t Minh Xà", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader11 image:PetHeader11_23", 1, 4, 0, 0, 36251, 8136},
	[185] = {"Thñc C¯t Minh Xà", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader11 image:PetHeader11_23", 1, 4, 0, 0, 36252, 8137},
	[186] = {"Thñc C¯t Minh Xà", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader11 image:PetHeader11_23", 1, 4, 0, 0, 36263, 8138},
	[187] = {"Thñc C¯t Minh Xà", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader11 image:PetHeader11_23", 1, 4, 0, 0, 36274, 8139},
	[188] = {"Thñc C¯t Minh Xà", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader11 image:PetHeader11_23", 1, 4, 0, 0, 36285, 8140},
	[189] = {"Thñc C¯t Minh Xà", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_23", 1, 4, 0, 0, 36296, 8141},
	[190] = {"Thñc C¯t Minh Xà", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_23", 1, 4, 0, 0, 36307, 8142},
	[191] = {"Thñc C¯t Minh Xà", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_23", 1, 4, 0, 0, 36318, 8143},
	[192] = {"Linh Vu Nguy®t Th¥n", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_24", 1, 4, 0, 0, 36366, 8152},
	[193] = {"Linh Vu Nguy®t Th¥n", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_24", 1, 4, 0, 0, 36377, 8153},
	[194] = {"Linh Vu Nguy®t Th¥n", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_24", 1, 4, 0, 0, 36388, 8154},
	[195] = {"Linh Vu Nguy®t Th¥n", "#cbe38ff[Phong Cách S½ Kiªn]", "set:PetHeader11 image:PetHeader11_24", 1, 4, 0, 0, 62195, 8155},
	[196] = {"CØu Thiên Th¥n Hoàng", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader11 image:PetHeader11_25", 1, 4, 0, 0, 36414, 8288},
	[197] = {"CØu Thiên Th¥n Hoàng", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader11 image:PetHeader11_25", 1, 4, 0, 0, 36425, 8289},
	[198] = {"CØu Thiên Th¥n Hoàng", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader11 image:PetHeader11_25", 1, 4, 0, 0, 36436, 8290},
	[199] = {"CØu Thiên Th¥n Hoàng", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader11 image:PetHeader11_25", 1, 4, 0, 0, 36447, 8291},
	[200] = {"CØu Thiên Th¥n Hoàng", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader11 image:PetHeader11_25", 1, 4, 0, 0, 36458, 8292},
	[201] = {"Ti¬u MÛ MÛ", "#cbe38ff[Phong Cách MÕn Mµng]", "set:PetHeader12CY image:PetHeader12CY_2", 1, 4, 0, 0, 62201, 8321},
	[202] = {"Linh TrÕch Cùng KÏ", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader12CY image:PetHeader12CY_1", 1, 4, 0, 0, 36484, 8316},
	[203] = {"Linh TrÕch Cùng KÏ", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader12CY image:PetHeader12CY_1", 1, 4, 0, 0, 36495, 8317},
	[204] = {"Linh TrÕch Cùng KÏ", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader12CY image:PetHeader12CY_1", 1, 4, 0, 0, 36506, 8318},
	[205] = {"Linh TrÕch Cùng KÏ", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader12CY image:PetHeader12CY_1", 1, 4, 0, 0, 36517, 8319},
	[206] = {"Linh TrÕch Cùng KÏ", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader12CY image:PetHeader12CY_1", 1, 4, 0, 0, 36528, 8320},
	[207] = {"Ma Hát LÕc", "#cbe38ff[Phong Cách C± Sát Duyên]", "set:PetHeader12CY image:PetHeader12CY_3", 1, 4, 0, 0, 37141, 8374},
	[208] = {"H¡c S½n Lão Lão", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader12CY image:PetHeader12CY_4", 1, 4, 0, 0, 36576, 8383},
	[209] = {"H¡c S½n Lão Lão", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader12CY image:PetHeader12CY_4", 1, 4, 0, 0, 36587, 8384},
	[210] = {"H¡c S½n Lão Lão", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader12CY image:PetHeader12CY_4", 1, 4, 0, 0, 36598, 8385},
	[211] = {"H¡c S½n Lão Lão", "#cbe38ff[Phong Cách Phó Bång Tuyªt]", "set:PetHeader12CY image:PetHeader12CY_4", 1, 4, 0, 0, 62211, 8386},
	[212] = {"Viêm Long Th¥n Quân", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader12CY image:PetHeader12CY_5", 1, 4, 0, 0, 37111, 9940},
	[213] = {"Nam Minh Long Quy", "#G[Phong Cách Biªn D¸ C¤p 1]", "set:PetHeader12CY image:PetHeader12CY_6", 1, 4, 0, 0, 36661, 8468},
	[214] = {"Nam Minh Long Quy", "#G[Phong Cách Biªn D¸ C¤p 2]", "set:PetHeader12CY image:PetHeader12CY_6", 1, 4, 0, 0, 36662, 8469},
	[215] = {"Nam Minh Long Quy", "#G[Phong Cách Biªn D¸ C¤p 3]", "set:PetHeader12CY image:PetHeader12CY_6", 1, 4, 0, 0, 36663, 8470},
	[216] = {"Nam Minh Long Quy", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader12CY image:PetHeader12CY_6", 1, 4, 0, 0, 36664, 8471},
	[217] = {"Nam Minh Long Quy", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader12CY image:PetHeader12CY_6", 1, 4, 0, 0, 36665, 8472},
	[218] = {"Nam Minh Long Quy", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader12CY image:PetHeader12CY_6", 1, 4, 0, 0, 36666, 8473},
	[219] = {"Nam Minh Long Quy", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader12CY image:PetHeader12CY_6", 1, 4, 0, 0, 36667, 8474},
	[220] = {"Nam Minh Long Quy", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader12CY image:PetHeader12CY_6", 1, 4, 0, 0, 36668, 8475},
	[221] = {"Thiên SÑ Tình Yêu", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader12CY image:PetHeader12CY_7", 1, 4, 0, 0, 36736, 8519},
	[222] = {"Thiên SÑ Tình Yêu", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader12CY image:PetHeader12CY_7", 1, 4, 0, 0, 36737, 8520},
	[223] = {"Thiên SÑ Tình Yêu", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader12CY image:PetHeader12CY_7", 1, 4, 0, 0, 36738, 8521},
	[224] = {"Thiên SÑ Tình Yêu", "#cbe38ff[Phong Cách Hµ Tinh Khung]", "set:PetHeader12CY image:PetHeader12CY_7", 1, 4, 0, 0, 36771, 8522},
	[225] = {"Mã ÐÕp Phi Yªn", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader12CY image:PetHeader12CY_8", 1, 4, 0, 0, 62225, 8477},
	[226] = {"Höa KÏ Lân", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader12CY image:PetHeader12CY_10", 1, 4, 0, 0, 37171, 10096},
	[227] = {"Løc Nhî Mi H¥u", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader12CY image:PetHeader12CY_9", 1, 4, 0, 0, 36864, 10097},
	[228] = {"Løc Nhî Mi H¥u", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader12CY image:PetHeader12CY_9", 1, 4, 0, 0, 36865, 10098},
	[229] = {"Løc Nhî Mi H¥u", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader12CY image:PetHeader12CY_9", 1, 4, 0, 0, 36866, 10099},
	[230] = {"Løc Nhî Mi H¥u", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader12CY image:PetHeader12CY_9", 1, 4, 0, 0, 36867, 10100},
	[231] = {"Løc Nhî Mi H¥u", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader12CY image:PetHeader12CY_9", 1, 4, 0, 0, 36868, 10101},
	[232] = {"Linh Tiêu BÕch TrÕch", "#B[Phong Cách Biªn D¸ C¤p 4]", "set:PetHeader12CY image:PetHeader12CY_11", 1, 4, 0, 0, 36934, 8721},
	[233] = {"Linh Tiêu BÕch TrÕch", "#B[Phong Cách Biªn D¸ C¤p 5]", "set:PetHeader12CY image:PetHeader12CY_11", 1, 4, 0, 0, 36935, 8722},
	[234] = {"Linh Tiêu BÕch TrÕch", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader12CY image:PetHeader12CY_11", 1, 4, 0, 0, 36936, 8723},
	[235] = {"Linh Tiêu BÕch TrÕch", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader12CY image:PetHeader12CY_11", 1, 4, 0, 0, 36937, 8724},
	[236] = {"Linh Tiêu BÕch TrÕch", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader12CY image:PetHeader12CY_11", 1, 4, 0, 0, 36938, 8725},
	[237] = {"Linh Tiêu BÕch TrÕch", "#cbe38ff[Phong Cách Thß½ng T¸ch]", "set:PetHeader12CY image:PetHeader12CY_11", 1, 4, 0, 0, 37151, 8726},
	[238] = {"S· Ti¬u CØu", "#B[Phong Cách Biªn D¸ C¤p 6]", "set:PetHeader12CY image:PetHeader12CY_12", 1, 4, 0, 0, 37006, 8802},
	[239] = {"S· Ti¬u CØu", "#cbe38ff[Phong Cách Biªn D¸ C¤p 7]", "set:PetHeader12CY image:PetHeader12CY_12", 1, 4, 0, 0, 37007, 8803},
	[240] = {"S· Ti¬u CØu", "#cbe38ff[Phong Cách Biªn D¸ C¤p 8]", "set:PetHeader12CY image:PetHeader12CY_12", 1, 4, 0, 0, 37008, 8804},
	[241] = {"S· Ti¬u CØu", "#cbe38ff[Phong Cách Nghê Thái]", "set:PetHeader12CY image:PetHeader12CY_12", 1, 4, 0, 0, 37061, 8805},
	[242] = {"Ma Hát LÕc", "#cbe38ff[Phong Cách Ô Giang H§n]", "set:PetHeader12CY image:PetHeader12CY_13", 1, 4, 0, 0, 37161, 8806},
	[243] = {"Thái Dß½ng Th¥n Ði¬u", "#cbe38ff[Phong Cách Hiªm]", "set:PetHeader12CY image:PetHeader12CY_15", 1, 4, 0, 0, 62243, 8903},
}
VH_HL_DS = {0, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243}

local g_trang = 1
local g_chon = 1
local g_tt = -1
local g_ds = {}
local g_bd = {}
local g_o, g_do, g_dung = {}, {}, {}
local g_mh = 0

local function Int(v)
	if v == nil then return 0 end
	if v >= 2147483648 then return v - 4294967296 end
	return v
end

local function MD(i)
	if VHHL_XEM ~= nil and i >= 860 and i <= 867 then
		return VHHL_XEM.bst[i - 859] or 0
	end
	local v = DataPool:GetPlayerMission_DataRound(i)
	if v == nil then return 0 end
	return v
end

local function Mu2(b)
	local r = 1
	for i = 1, b do r = r * 2 end
	return r
end

local function CoKieu(id)
	local v = MD(MD_BST + math.floor(id / 31))
	if v <= 0 then return 0 end
	return math.mod(math.floor(v / Mu2(math.mod(id, 31))), 2)
end

local function SoDaMo()
	local n = 0
	for i = 1, table.getn(VH_HL_DS) do
		if CoKieu(VH_HL_DS[i]) == 1 then n = n + 1 end
	end
	return n
end


local function KieuTT(i)
	if VHHL_XEM ~= nil then return VHHL_XEM.kieu end
	if i == nil or i < 0 or not Pet:IsPresent(i) then return -1 end
	local h, l = Pet:GetGUID(i)
	h, l = Int(h), Int(l)
	for r = 0, SO_BG - 1 do
		local o = MD_TT + r * 3
		local a, b = MD(o), MD(o + 1)
		if (a == h and b == l) or (a == l and b == h) then
			local v = MD(o + 2)
			if v > 0 then return math.floor(v / 65536) - 1 end
			return -1
		end
	end
	return -1
end

local function PhamChat(i)
	if VHHL_XEM ~= nil then return VHHL_XEM.pc end
	local m = Pet:GetStrAptitude(i)
	local t = {Pet:GetIntAptitude(i), Pet:GetPFAptitude(i), Pet:GetStaAptitude(i), Pet:GetDexAptitude(i)}
	for k = 1, 4 do
		if t[k] ~= nil and t[k] > m then m = t[k] end
	end
	local q = math.floor(m / 1000)
	if q < 1 then q = 1 end
	if q > 7 then q = 7 end
	return q
end


local function BienDi(i)
	if VHHL_XEM ~= nil then return VHHL_XEM.bd end
	local _, l = Pet:GetGUID(i)
	local v = g_bd[Int(l)]
	if v ~= nil then return v end
	local loai = Pet:GetPetType(i)
	if loai == 0 then return 0 end
	if loai == 1 then return 1 end
	return -1
end


local function DuDK(i, id)
	local t = VH_HL_BANG[id]
	if VHHL_XEM ~= nil then
		local x = VHHL_XEM
		if t == nil or x.bd < 0 then return 0 end
		if x.ng < t[5] or x.lt < t[6] or x.bd < t[7] or x.pc < t[4] then return 0 end
		return 1
	end
	if t == nil or i < 0 or not Pet:IsPresent(i) then return 0 end
	local bd = BienDi(i)
	if bd < 0 then return 0 end
	if Pet:GetSavvy(i) < t[5] or Pet:GetLixing(i) < t[6] or bd < t[7] or PhamChat(i) < t[4] then return 0 end
	return 1
end

local function Tip(s)
	PushDebugMessage(s)
end

local function GuiXS(ham, ts)
	Clear_XSCRIPT()
	Set_XSCRIPT_ScriptID(SC_HL)
	Set_XSCRIPT_Function_Name(ham)
	for k = 1, table.getn(ts) do
		Set_XSCRIPT_Parameter(k - 1, ts[k])
	end
	Set_XSCRIPT_ParamCount(table.getn(ts))
	Send_XSCRIPT()
end


function VH_HuyenLinh_Mo(id)
	if id == nil then id = -1 end
	GuiXS("HuyenLinh_Mo", {id})
end

function VH_HuyenLinh_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_PET_PAGE")
	this:RegisterEvent("DELETE_PET")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	this:RegisterEvent("PLAYER_LEAVE_WORLD")
end

function VH_HuyenLinh_OnLoad()
	for k = 1, SO_O do
		g_o[k] = _G["VH_HuyenLinh_O" .. k]
		g_do[k] = _G["VH_HuyenLinh_O" .. k .. "_Do"]
		g_dung[k] = _G["VH_HuyenLinh_O" .. k .. "_Dung"]
	end
	VH_HuyenLinh_Tab3:SetCheck(1)
end

local function DSTT()
	VH_HuyenLinh_ChonTT:ResetList()
	g_ds = {}
	if VHHL_XEM ~= nil then
		VH_HuyenLinh_ChonTT:AddTextItem(VHHL_XEM.ten or "", g_tt)
		VH_HuyenLinh_ChonTT:SetText(VHHL_XEM.ten or "")
		return
	end
	local dau = -1
	local co = 0
	for i = 0, 9 do
		if Pet:IsPresent(i) then
			local s = Pet:GetPetList_Appoint(i)
			if s == nil then s = "" end
			if KieuTT(i) >= 0 then s = s .. "#cfff263(Huy­n)" end
			if Pet:GetIsFighting(i) then
				s = "#c0A9605" .. s
			elseif Pet:GetIsPossession(i) then
				s = "#c996699" .. s
			end
			VH_HuyenLinh_ChonTT:AddTextItem(s, i)
			table.insert(g_ds, {i = i, s = s})
			if dau < 0 then dau = i end
			if i == g_tt then co = 1 end
		end
	end
	if co == 0 then g_tt = dau end
	if g_tt >= 0 then
		local s = Pet:GetPetList_Appoint(g_tt)
		if s == nil then s = "" end
		VH_HuyenLinh_ChonTT:SetText(s)
	else
		VH_HuyenLinh_ChonTT:SetText("")
	end
end




function VHHL_DK(cs, ten)
	local w = nil
	local e = _G[cs .. "_Env"]
	if type(e) == "table" then w = e[ten] end
	if w == nil or type(w) == "function" or type(w) == "number" or type(w) == "string" or type(w) == "boolean" then return nil end
	return w
end
function VHHL_DauThuGiu()
	if type(g_DauThu_DaGan) == "table" and (g_DauThu_DaGan[1] == 1 or g_DauThu_DaGan[2] == 1) then return 1 end
	local f = VHHL_DK("PlayerQuicklyEnter", "DauThu_Tran_Frame")
	local v = false
	if f ~= nil then pcall(function() v = f:IsVisible() end) end
	if v then return 1 end
	return 0
end
function VHHL_NhaKhac()
	local ds = {{"PetJian", "PetJian_FakeObject"}, {"PlayerQuicklyEnter", "DauThu_Tran_ModelB"}}
	for k = 1, table.getn(ds) do
		local w = VHHL_DK(ds[k][1], ds[k][2])
		if w ~= nil then pcall(function() w:SetFakeObject("") end) end
	end
	if g_VH_HL_MH == 1 then
		local p = VHHL_DK("Pet", "Pet_FakeObject")
		if p ~= nil then
			pcall(function() p:SetFakeObject("") end)
			pcall(function() p:SetFakeObject("My_Pet") end)
			g_VH_HL_MH = 0
		end
	end
end

local function GoMH()
	if g_mh == 1 then
		pcall(function() VH_HuyenLinh_FakeObject:SetFakeObject("") end)
		g_mh = 0
	end
end

local function VeMH(id)
	local t = VH_HL_BANG[id]
	GoMH()
	if t == nil or t[8] <= 0 or DataPool.SetRabbitModel == nil then
		VH_HuyenLinh_KhongXem:Show()
		return
	end
	if VHHL_DauThuGiu() == 1 then
		VH_HuyenLinh_KhongXem:Show()
		return
	end
	VHHL_NhaKhac()
	-- HJ (setup/huyenlinh_install.py): SetRabbitModel(CharModelEx id) + FakeObject "Rabbit" (CY dung ban 3 tham so cua hook dinput8)
	local ok = pcall(function() DataPool:SetRabbitModel(t[9]) end)
	if ok then
		ok = pcall(function() VH_HuyenLinh_FakeObject:SetFakeObject("Rabbit") end)
	end
	if ok and FakeObj_SetCamera ~= nil then
		pcall(function() FakeObj_SetCamera("Rabbit", 1, 1.0) FakeObj_SetCamera("Rabbit", 2, 5.0) end)
	end
	if ok then
		g_mh = 1
		VH_HuyenLinh_KhongXem:Hide()
	else
		VH_HuyenLinh_KhongXem:Show()
	end
end

local function VeDK(id)
	local t = VH_HL_BANG[id]
	if t == nil then return end
	VH_HuyenLinh_Can_Ngo:SetText("#cfff263" .. t[5])
	VH_HuyenLinh_Can_Linh:SetText("#cfff263" .. t[6])
	if t[7] == 0 then
		VH_HuyenLinh_Can_BienDi:SetText("#cfff263Bäo bäo")
	else
		VH_HuyenLinh_Can_BienDi:SetText("#cfff263C¤p " .. t[7])
	end
	VH_HuyenLinh_Can_PhamChat:SetText("#cfff263" .. (TEN_Q_CAN[t[4]] or ""))
	if g_tt < 0 or (VHHL_XEM == nil and not Pet:IsPresent(g_tt)) then
		VH_HuyenLinh_Co_Ngo:SetText("")
		VH_HuyenLinh_Co_Linh:SetText("")
		VH_HuyenLinh_Co_BienDi:SetText("")
		VH_HuyenLinh_Co_PhamChat:SetText("")
		return
	end
	local ng, lt, bd, pc
	if VHHL_XEM ~= nil then
		ng, lt, bd, pc = VHHL_XEM.ng, VHHL_XEM.lt, VHHL_XEM.bd, VHHL_XEM.pc
	else
		ng, lt, bd, pc = Pet:GetSavvy(g_tt), Pet:GetLixing(g_tt), BienDi(g_tt), PhamChat(g_tt)
	end
	VH_HuyenLinh_Co_Ngo:SetText((ng >= t[5] and MAU_DUNG or MAU_SAI) .. ng)
	VH_HuyenLinh_Co_Linh:SetText((lt >= t[6] and MAU_DUNG or MAU_SAI) .. lt)
	if bd < 0 then
		VH_HuyenLinh_Co_BienDi:SetText(MAU_SAI .. "Trß·ng thành")
	elseif bd == 0 then
		VH_HuyenLinh_Co_BienDi:SetText((t[7] == 0 and MAU_DUNG or MAU_SAI) .. "Bäo bäo")
	else
		VH_HuyenLinh_Co_BienDi:SetText((bd >= t[7] and MAU_DUNG or MAU_SAI) .. "C¤p " .. bd)
	end
	VH_HuyenLinh_Co_PhamChat:SetText((pc >= t[4] and MAU_DUNG or MAU_SAI) .. (TEN_Q[pc] or ""))
end

function VH_HuyenLinh_VeLai()
	local n = table.getn(VH_HL_DS)
	local so_trang = math.floor((n + SO_O - 1) / SO_O)
	if g_trang < 1 then g_trang = 1 end
	if g_trang > so_trang then g_trang = so_trang end
	if g_chon < 1 or g_chon > n then g_chon = 1 end
	local dang = KieuTT(g_tt)
	for k = 1, SO_O do
		local idx = (g_trang - 1) * SO_O + k
		local id = VH_HL_DS[idx]
		local o = g_o[k]
		if id == nil then
			o:SetActionItem(-1)
			o:Hide()
		else
			o:Show()
			local a = DataPool:CreateActionItemForShow(ITEM0 + id, 1)
			if a ~= nil and a:GetID() ~= 0 then
				o:SetActionItem(a:GetID())
			else
				o:SetActionItem(-1)
			end
			local co = CoKieu(id)
			if co == 1 then
				o:SetProperty("Alpha", "1")
			else
				o:SetProperty("Alpha", "0.35")
			end
			if co == 1 and g_tt >= 0 and DuDK(g_tt, id) == 0 then g_do[k]:Show() else g_do[k]:Hide() end
			if dang == id then g_dung[k]:Show() else g_dung[k]:Hide() end
			if idx == g_chon then o:SetPushed(1) else o:SetPushed(0) end
		end
	end
	VH_HuyenLinh_Trang:SetText("#cfff263" .. g_trang .. " / " .. so_trang .. "  (" .. SoDaMo() .. "/" .. n .. ")")
	local id = VH_HL_DS[g_chon]
	local t = VH_HL_BANG[id]
	if t ~= nil then
		VH_HuyenLinh_Ten:SetText("#gFF0FA0" .. t[1])
		VH_HuyenLinh_PhongCach:SetText(t[2])
		VeDK(id)
	end
end

local function ChonKieu(id)
	for i = 1, table.getn(VH_HL_DS) do
		if VH_HL_DS[i] == id then
			g_chon = i
			g_trang = math.floor((i - 1) / SO_O) + 1
			return 1
		end
	end
	return 0
end

function VH_HuyenLinh_OnEvent(event)
	if event == "UI_COMMAND" and tonumber(arg0) == UI_HL then

		if arg1 ~= nil and tonumber(arg1) == -9 then
			VHHL_XEM = nil
			VH_HuyenLinh_Mo(-1)
			return
		end
		local lydo = Get_XParam_INT(0)
		if tonumber(lydo) == 9 then
			VH_HuyenLinh_XemNhan()
			return
		end
		VHHL_XEM = nil
		VH_HuyenLinh_NutDung:Show()
		VH_HuyenLinh_NutBo:Show()
		local id = Get_XParam_INT(1)
		local l = Get_XParam_INT(2)
		local s = Get_XParam_STR(0)
		g_bd = {}
		if s ~= nil then
			for a, b in string.gfind(s, "(%-?%d+):(%-?%d+);") do
				g_bd[tonumber(a)] = tonumber(b)
			end
		end
		if l ~= nil and l ~= 0 then
			for i = 0, 9 do
				if Pet:IsPresent(i) then
					local _, pl = Pet:GetGUID(i)
					if Int(pl) == l then g_tt = i end
				end
			end
		end
		if id ~= nil and id >= 0 then ChonKieu(id) end
		if not this:IsVisible() then
			local p = Variable:GetVariable("SelfUnionPos")
			if p ~= nil then VH_HuyenLinh_Frame:SetProperty("UnifiedPosition", p) end
			this:Show()
		end
		VH_HuyenLinh_Tab3:SetCheck(1)
		DSTT()
		VH_HuyenLinh_VeLai()
		VeMH(VH_HL_DS[g_chon])
		return
	end
	if (event == "UPDATE_PET_PAGE" or event == "DELETE_PET") and this:IsVisible() then
		DSTT()
		VH_HuyenLinh_VeLai()
		return
	end
	if event == "HIDE_ON_SCENE_TRANSED" or event == "PLAYER_LEAVE_WORLD" then
		this:Hide()
	end
end

function VH_HuyenLinh_ChonO(k)
	local idx = (g_trang - 1) * SO_O + k
	if VH_HL_DS[idx] == nil then return end
	g_chon = idx
	VH_HuyenLinh_VeLai()
	VeMH(VH_HL_DS[idx])
end

function VH_HuyenLinh_LatTrang(d)
	g_trang = g_trang + d
	VH_HuyenLinh_VeLai()
end

function VH_HuyenLinh_OnChonTT()
	if VHHL_XEM ~= nil then return end

	local txt, i = VH_HuyenLinh_ChonTT:GetCurrentSelect()
	local moi = -1
	i = tonumber(i)
	if i ~= nil and i >= 0 and i <= 9 and Pet:IsPresent(i) then moi = i end
	if moi < 0 and txt ~= nil then
		for k = 1, table.getn(g_ds) do
			if g_ds[k].s == txt then moi = g_ds[k].i end
		end
	end
	if moi < 0 then
		Tip("Chßa xác ð¸nh ðßþc trân thú ðã ch÷n (" .. tostring(txt) .. " / " .. tostring(i) .. ").")
		return
	end
	g_tt = moi
	local s = Pet:GetPetList_Appoint(g_tt)
	if s == nil then s = "" end
	VH_HuyenLinh_ChonTT:SetText(s)
	VH_HuyenLinh_VeLai()
end

function VH_HuyenLinh_Dung_Click()
	if VHHL_XEM ~= nil then return end
	local id = VH_HL_DS[g_chon]
	if g_tt < 0 or not Pet:IsPresent(g_tt) then
		Tip("Hãy ch÷n mµt trân thú.")
		return
	end
	if CoKieu(id) ~= 1 then
		Tip("Các hÕ chßa kích hoÕt ki¬u này (c¥n dùng Huy­n Ng÷c tß½ng Ñng).")
		return
	end
	if Pet:GetIsFighting(g_tt) then
		Tip("Trân thú ðang xu¤t chiªn, không th¬ Huy­n Linh.")
		return
	end
	if Pet:GetIsPossession(g_tt) then
		Tip("Trân thú ðang phø th¬, không th¬ Huy­n Linh.")
		return
	end
	if DuDK(g_tt, id) ~= 1 then
		Tip("Trân thú chßa ðü ði«u ki®n cüa ki¬u này.")
		return
	end
	local h, l = Pet:GetGUID(g_tt)
	GuiXS("HuyenLinh_Dung", {Int(h), Int(l), id})
end

function VH_HuyenLinh_Bo_Click()
	if VHHL_XEM ~= nil then return end
	if g_tt < 0 or not Pet:IsPresent(g_tt) then
		Tip("Hãy ch÷n mµt trân thú.")
		return
	end
	if KieuTT(g_tt) < 0 then
		Tip("Trân thú này chßa Huy­n Linh.")
		return
	end
	if Pet:GetIsFighting(g_tt) then
		Tip("Trân thú ðang xu¤t chiªn, không th¬ hoàn nguyên.")
		return
	end
	local h, l = Pet:GetGUID(g_tt)
	GuiXS("HuyenLinh_Bo", {Int(h), Int(l)})
end

function VH_HuyenLinh_Xoay(d)
	if d == 0 then
		VH_HuyenLinh_FakeObject:RotateEnd()
	else
		VH_HuyenLinh_FakeObject:RotateBegin(0.3 * d)
	end
end

function VH_HuyenLinh_TabThu()
	if VHHL_XEM ~= nil and VH_XemThu_VeThu ~= nil then
		Variable:SetVariable("OtherUnionPos", VH_HuyenLinh_Frame:GetProperty("UnifiedPosition"), 1)
		VH_XemThu_VeThu()
		return
	end
	Variable:SetVariable("SelfUnionPos", VH_HuyenLinh_Frame:GetProperty("UnifiedPosition"), 1)
	this:Hide()
	TogglePetPage()
end

function VH_HuyenLinh_TabNguThu()
	if VHHL_XEM ~= nil and VH_XemThu_VeThu ~= nil then
		Variable:SetVariable("SelfUnionPos", VH_HuyenLinh_Frame:GetProperty("UnifiedPosition"), 1)
		VH_XemThu_NguThu()
		return
	end
	Variable:SetVariable("SelfUnionPos", VH_HuyenLinh_Frame:GetProperty("UnifiedPosition"), 1)
	this:Hide()
	PushEvent("UI_COMMAND", 201803041)
end

function VH_HuyenLinh_TabNguyenDan()
	if VHHL_XEM ~= nil and VH_XemThu_VeThu ~= nil then
		VH_HuyenLinh_Tab4:SetCheck(0)
		Variable:SetVariable("OtherUnionPos", VH_HuyenLinh_Frame:GetProperty("UnifiedPosition"), 1)
		VH_XemThu_Gui(6)
		return
	end

	VH_HuyenLinh_Tab4:SetCheck(0)
	Variable:SetVariable("SelfUnionPos", VH_HuyenLinh_Frame:GetProperty("UnifiedPosition"), 1)
	this:Hide()
	PushEvent("UI_COMMAND", 201811192, g_tt)
end

function VH_HuyenLinh_Dong()
	this:Hide()
end

function VH_HuyenLinh_OnHidden()
	GoMH()
	VHHL_XEM = nil
	VH_HuyenLinh_FakeObject:RotateEnd()
end





VHHL_XEM = nil
function VH_HuyenLinh_XemNhan()
	local x = VH_XEMTHU
	local l = Int(tonumber(Get_XParam_INT(2)))
	if x == nil or l == 0 or l ~= x.l then
		Tip("#HKhông tìm th¤y trân thú này cüa ð¯i phß½ng (ð¯i phß½ng ðã c¤t ho£c ð±i trân thú).")
		return
	end
	local b = {}
	for k = 0, 7 do b[k + 1] = tonumber(Get_XParam_INT(3 + k)) or 0 end
	local s = nil
	pcall(function() s = Pet:Other_GetPetList_Appoint(x.idx) end)
	if s == nil or s == "" then pcall(function() s = Pet:Other_GetName(x.idx) end) end
	VHHL_XEM = {idx = x.idx, kieu = tonumber(Get_XParam_INT(1)) or -1, bst = b, bd = tonumber(Get_XParam_INT(11)) or -1,
		ng = tonumber(Get_XParam_INT(12)) or 0, lt = tonumber(Get_XParam_INT(13)) or 0, pc = tonumber(Get_XParam_INT(14)) or 1, ten = s or ""}
	g_tt = x.idx
	if VHHL_XEM.kieu >= 0 then ChonKieu(VHHL_XEM.kieu) end
	if not this:IsVisible() then
		local p = Variable:GetVariable("OtherUnionPos")
		if p ~= nil then VH_HuyenLinh_Frame:SetProperty("UnifiedPosition", p) end
		this:Show()
	end
	VH_HuyenLinh_NutDung:Hide()
	VH_HuyenLinh_NutBo:Hide()
	VH_HuyenLinh_Tab3:SetCheck(1)
	DSTT()
	VH_HuyenLinh_VeLai()
	VeMH(VH_HL_DS[g_chon])
end

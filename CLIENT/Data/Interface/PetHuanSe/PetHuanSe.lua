
local g_Huanse_Frame_UnifiedPosition

local g_Huanse_YuanBaoPay = 1	--??????
local g_Huanse_NeedMoney = 50000
local g_ExteriorType = 4 						--????
local g_MaxBarNum
local g_CurSelExteriorID = 0
local g_Huanse_CurColorIndex = -1   --??????????? ?1??
local g_Huanse_MaxColorCount = 9    --?????

local g_clientNpcId = -1

--chiªm ðßþc ngoÕi hình nhuµm màu ð° tiêu tên
local g_Huanse_IconList = {}

--chiªm ðßþc ngoÕi hình nhuµm màu mông h°ng ð° tiêu tên
local g_Huanse_IconMaskList = {}

--chiªm ðßþc ngoÕi hình nhuµm màu ðµng v¨ tiêu tên
local g_Huanse_IconAniList = {}

--hß¾ng dçn tra cÑu ð¯i Ñng MDv¸ s±
local g_Huanse_PetPossNameList = {
	[1] = "#{FTWX_110511_02}",	--?????
	[2] = "#{FTWX_110511_03}",	--?????
	[3] = "#{FTWX_110511_04}",	--?????
	[4] = "#{FTWX_110511_05}",	--?????
	[5] = "#{ZSHT_110301_03}",	--?????
	[6] = "#{FTHS_140417_01}",	--?????
	[7] = "#{FTHS_150113_01}",	--?????
	[8] = "#{FTHS_150805_01}",	--?????
	[9] = "#{ZNLSG_230215_359}",	--????????
	[10] = "#{ZNLSG_230818_07}" ,
	[11] = "#{YYLL_240730_10}",
	[12] = "Phøng Linh",	-- P372 phu the 3.72
	[13] = "Sß½ng HÕc",	-- P372 phu the 3.72
	[14] = "CØu Vî",	-- P372 phu the 3.72
	[15] = "Hàm Nguy®t",	-- P372 phu the 3.72
	[16] = "Minh Vß½ng",	-- P372 phu the 3.72
	[17] = "Trøc Mµng",	-- P372 phu the 3.72
	[18] = "B¡c Minh",	-- P372 phu the 3.72
	[19] = "CØu Vî H°",	-- CY phu the (setup/cy_poss_install.py)
	[20] = "Du Long QL",	-- CY phu the (setup/cy_poss_install.py)
	[21] = "Hoan Ði®p QL",	-- CY phu the (setup/cy_poss_install.py)
	[22] = "Ti«m Uyên QL",	-- CY phu the (setup/cy_poss_install.py)
	[23] = "Bång Tuyªt",	-- CY phu the (setup/cy_poss_install.py)
	[24] = "Mai Hß½ng",	-- CY phu the (setup/cy_poss_install.py)
	[25] = "Tinh Hà",	-- CY phu the (setup/cy_poss_install.py)
	[26] = "Thüy Mµng",	-- CY phu the (setup/cy_poss_install.py)
	[27] = "Thanh Loan",	-- CY phu the (setup/cy_poss_install.py)
}

--chiªm ðßþc dung hþp ðµ li®t bi¬u
local PetHuanSe_CboSearchItem = 
{
	[1] = "0~2",		--0~2
	[2] = "3~5",		--3~5
	[3] = "6~7",		--6~7
	[4] = "8~9",		--8~9
	[5] = "10",		    --10
}

local g_PetHuanSeTbl = 
{
	[1] = 0, 	--????0-2
	[2] = 3, 	--????3-5
	[3] = 6, 	--????6-7
	[4] = 8, 	--????8-9
	[5] = 10,	--????10
}
local g_Huanse_IndexToExterior = {}
local g_P372Base = 12	-- P372 phu the 3.72
-- P372 phu the 3.72 (setup/port372_poss_npc.py): loai 13-18 sau 12 loai cua game, moi mau = 1 dong Exterior_Poss
P372Poss_Types = {
	{name = "Sß½ng HÕc", icon = "set:P372_PetPossJian1 image:P372_PetPossJian1_8", ids = {103, 104, 105, 106, 107, 108, 109, 110, 111}, icons = {"set:P372_PetPossJian4 image:P372_PetPossJian4_16", "set:P372_PetPossJian5 image:P372_PetPossJian5_8", "set:P372_PetPossJian5 image:P372_PetPossJian5_5", "set:P372_PetPossJian5 image:P372_PetPossJian5_6", "set:P372_PetPossJian5 image:P372_PetPossJian5_7", "set:P372_PetPossJian5 image:P372_PetPossJian5_4", "set:P372_PetPossJian5 image:P372_PetPossJian5_1", "set:P372_PetPossJian5 image:P372_PetPossJian5_3", "set:P372_PetPossJian5 image:P372_PetPossJian5_2"}},
	{name = "CØu Vî", icon = "set:P372_PetPossJian7 image:P372_PetPossJian7_13", ids = {112}, icons = {"set:P372_PetPossJian7 image:P372_PetPossJian7_13"}},
	{name = "Hàm Nguy®t", icon = "set:P372_PetPossJian7 image:P372_PetPossJian7_15", ids = {113, 114, 115, 116, 117, 118, 119, 120, 121}, icons = {"set:P372_PetPossJian7 image:P372_PetPossJian7_15", "set:P372_PetPossJian7 image:P372_PetPossJian7_16", "set:P372_PetPossJian8 image:P372_PetPossJian8_1", "set:P372_PetPossJian8 image:P372_PetPossJian8_2", "set:P372_PetPossJian8 image:P372_PetPossJian8_3", "set:P372_PetPossJian8 image:P372_PetPossJian8_4", "set:P372_PetPossJian8 image:P372_PetPossJian8_5", "set:P372_PetPossJian8 image:P372_PetPossJian8_6", "set:P372_PetPossJian8 image:P372_PetPossJian8_7"}},
	{name = "Minh Vß½ng", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_8", ids = {122, 123}, icons = {"set:P372_PetPossJian8 image:P372_PetPossJian8_9", "set:P372_PetPossJian8 image:P372_PetPossJian8_10"}},
	{name = "Trøc Mµng", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_11", ids = {124, 125, 126, 127, 128, 129, 130, 131, 132}, icons = {"set:P372_PetPossJian8 image:P372_PetPossJian8_11", "set:P372_PetPossJian8 image:P372_PetPossJian8_12", "set:P372_PetPossJian8 image:P372_PetPossJian8_13", "set:P372_PetPossJian8 image:P372_PetPossJian8_14", "set:P372_PetPossJian8 image:P372_PetPossJian8_15", "set:P372_PetPossJian8 image:P372_PetPossJian8_16", "set:P372_PetPossJian9 image:P372_PetPossJian9_1", "set:P372_PetPossJian9 image:P372_PetPossJian9_2", "set:P372_PetPossJian9 image:P372_PetPossJian9_3"}},
	{name = "B¡c Minh", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_4", ids = {133, 134, 135, 136, 137, 138, 139, 140, 141}, icons = {"set:P372_PetPossJian9 image:P372_PetPossJian9_4", "set:P372_PetPossJian9 image:P372_PetPossJian9_5", "set:P372_PetPossJian9 image:P372_PetPossJian9_6", "set:P372_PetPossJian9 image:P372_PetPossJian9_7", "set:P372_PetPossJian9 image:P372_PetPossJian9_8", "set:P372_PetPossJian9 image:P372_PetPossJian9_9", "set:P372_PetPossJian9 image:P372_PetPossJian9_10", "set:P372_PetPossJian9 image:P372_PetPossJian9_11", "set:P372_PetPossJian9 image:P372_PetPossJian9_12"}},
	{name = "CØu Vî H°", icon = "set:VHCV21 image:VHCV21_1", ids = {222, 223, 224, 225, 226, 227, 228, 229, 230}, icons = {"set:VHCV21 image:VHCV21_1", "set:VHCV21 image:VHCV21_2", "set:VHCV21 image:VHCV21_3", "set:VHCV21 image:VHCV21_4", "set:VHCV21 image:VHCV21_5", "set:VHCV21 image:VHCV21_6", "set:VHCV21 image:VHCV21_7", "set:VHCV21 image:VHCV21_8", "set:VHCV21 image:VHCV21_9"}},	-- CY phu the (setup/cy_poss_install.py)
	{name = "Du Long QL", icon = "set:VHGL1 image:VHGL1_1", ids = {142, 143, 144, 145, 146, 147, 148, 149, 150}, icons = {"set:VHGL1 image:VHGL1_1", "set:VHGL1 image:VHGL1_2", "set:VHGL1 image:VHGL1_3", "set:VHGL1 image:VHGL1_4", "set:VHGL1 image:VHGL1_5", "set:VHGL1 image:VHGL1_6", "set:VHGL1 image:VHGL1_7", "set:VHGL1 image:VHGL1_8", "set:VHGL1 image:VHGL1_9"}},	-- CY phu the (setup/cy_poss_install.py)
	{name = "Hoan Ði®p QL", icon = "set:VHGL1 image:VHGL1_11", ids = {151, 152, 153, 154, 155, 156, 157, 158, 159}, icons = {"set:VHGL1 image:VHGL1_11", "set:VHGL1 image:VHGL1_12", "set:VHGL1 image:VHGL1_13", "set:VHGL1 image:VHGL1_14", "set:VHGL1 image:VHGL1_15", "set:VHGL1 image:VHGL1_16", "set:VHGL1 image:VHGL1_17", "set:VHGL1 image:VHGL1_18", "set:VHGL1 image:VHGL1_19"}},	-- CY phu the (setup/cy_poss_install.py)
	{name = "Ti«m Uyên QL", icon = "set:VHGL1 image:VHGL1_21", ids = {160, 161, 162, 163, 164, 165, 166, 167, 168}, icons = {"set:VHGL1 image:VHGL1_21", "set:VHGL1 image:VHGL1_22", "set:VHGL1 image:VHGL1_23", "set:VHGL1 image:VHGL1_24", "set:VHGL1 image:VHGL1_25", "set:VHGL1 image:VHGL1_26", "set:VHGL1 image:VHGL1_27", "set:VHGL1 image:VHGL1_28", "set:VHGL1 image:VHGL1_29"}},	-- CY phu the (setup/cy_poss_install.py)
	{name = "Bång Tuyªt", icon = "set:VHGL1 image:VHGL1_31", ids = {169, 170, 171, 172, 173, 174, 175, 176, 177}, icons = {"set:VHGL1 image:VHGL1_31", "set:VHGL1 image:VHGL1_32", "set:VHGL1 image:VHGL1_33", "set:VHGL1 image:VHGL1_34", "set:VHGL1 image:VHGL1_35", "set:VHGL1 image:VHGL1_36", "set:VHGL1 image:VHGL1_37", "set:VHGL1 image:VHGL1_38", "set:VHGL1 image:VHGL1_39"}},	-- CY phu the (setup/cy_poss_install.py)
	{name = "Mai Hß½ng", icon = "set:VHGL1 image:VHGL1_41", ids = {178, 179, 180, 181, 182, 183, 184, 185, 186}, icons = {"set:VHGL1 image:VHGL1_41", "set:VHGL1 image:VHGL1_42", "set:VHGL1 image:VHGL1_43", "set:VHGL1 image:VHGL1_44", "set:VHGL1 image:VHGL1_45", "set:VHGL1 image:VHGL1_46", "set:VHGL1 image:VHGL1_47", "set:VHGL1 image:VHGL1_48", "set:VHGL1 image:VHGL1_49"}},	-- CY phu the (setup/cy_poss_install.py)
	{name = "Tinh Hà", icon = "set:VHGL1 image:VHGL1_51", ids = {187, 188, 189, 190, 191, 192, 193, 194, 195}, icons = {"set:VHGL1 image:VHGL1_51", "set:VHGL1 image:VHGL1_52", "set:VHGL1 image:VHGL1_53", "set:VHGL1 image:VHGL1_54", "set:VHGL1 image:VHGL1_55", "set:VHGL1 image:VHGL1_56", "set:VHGL1 image:VHGL1_57", "set:VHGL1 image:VHGL1_58", "set:VHGL1 image:VHGL1_59"}},	-- CY phu the (setup/cy_poss_install.py)
	{name = "Thüy Mµng", icon = "set:VHGL1 image:VHGL1_61", ids = {205, 206, 207, 208, 209, 210, 211, 212, 213}, icons = {"set:VHGL1 image:VHGL1_61", "set:VHGL1 image:VHGL1_62", "set:VHGL1 image:VHGL1_63", "set:VHGL1 image:VHGL1_64", "set:VHGL1 image:VHGL1_65", "set:VHGL1 image:VHGL1_66", "set:VHGL1 image:VHGL1_67", "set:VHGL1 image:VHGL1_68", "set:VHGL1 image:VHGL1_69"}},	-- CY phu the (setup/cy_poss_install.py)
	{name = "Thanh Loan", icon = "set:VHGL1 image:VHGL1_71", ids = {214, 215, 216, 217, 218, 219, 220, 221}, icons = {"set:VHGL1 image:VHGL1_71", "set:VHGL1 image:VHGL1_72", "set:VHGL1 image:VHGL1_73", "set:VHGL1 image:VHGL1_74", "set:VHGL1 image:VHGL1_75", "set:VHGL1 image:VHGL1_76", "set:VHGL1 image:VHGL1_77", "set:VHGL1 image:VHGL1_78"}},	-- CY phu the (setup/cy_poss_install.py)
}
P372Poss_Rows = {
	[103] = {name = "Sß½ng HÕc 1", icon = "set:P372_PetPossJian4 image:P372_PetPossJian4_16"},
	[104] = {name = "Sß½ng HÕc 2", icon = "set:P372_PetPossJian5 image:P372_PetPossJian5_8"},
	[105] = {name = "Sß½ng HÕc 3", icon = "set:P372_PetPossJian5 image:P372_PetPossJian5_5"},
	[106] = {name = "Sß½ng HÕc 4", icon = "set:P372_PetPossJian5 image:P372_PetPossJian5_6"},
	[107] = {name = "Sß½ng HÕc 5", icon = "set:P372_PetPossJian5 image:P372_PetPossJian5_7"},
	[108] = {name = "Sß½ng HÕc 6", icon = "set:P372_PetPossJian5 image:P372_PetPossJian5_4"},
	[109] = {name = "Sß½ng HÕc 7", icon = "set:P372_PetPossJian5 image:P372_PetPossJian5_1"},
	[110] = {name = "Sß½ng HÕc 8", icon = "set:P372_PetPossJian5 image:P372_PetPossJian5_3"},
	[111] = {name = "Sß½ng HÕc 9", icon = "set:P372_PetPossJian5 image:P372_PetPossJian5_2"},
	[112] = {name = "CØu Vî", icon = "set:P372_PetPossJian7 image:P372_PetPossJian7_13"},
	[113] = {name = "Hàm Nguy®t 1", icon = "set:P372_PetPossJian7 image:P372_PetPossJian7_15"},
	[114] = {name = "Hàm Nguy®t 2", icon = "set:P372_PetPossJian7 image:P372_PetPossJian7_16"},
	[115] = {name = "Hàm Nguy®t 3", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_1"},
	[116] = {name = "Hàm Nguy®t 4", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_2"},
	[117] = {name = "Hàm Nguy®t 5", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_3"},
	[118] = {name = "Hàm Nguy®t 6", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_4"},
	[119] = {name = "Hàm Nguy®t 7", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_5"},
	[120] = {name = "Hàm Nguy®t 8", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_6"},
	[121] = {name = "Hàm Nguy®t 9", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_7"},
	[122] = {name = "Minh Vß½ng 1", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_9"},
	[123] = {name = "Minh Vß½ng 2", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_10"},
	[124] = {name = "Trøc Mµng 1", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_11"},
	[125] = {name = "Trøc Mµng 2", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_12"},
	[126] = {name = "Trøc Mµng 3", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_13"},
	[127] = {name = "Trøc Mµng 4", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_14"},
	[128] = {name = "Trøc Mµng 5", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_15"},
	[129] = {name = "Trøc Mµng 6", icon = "set:P372_PetPossJian8 image:P372_PetPossJian8_16"},
	[130] = {name = "Trøc Mµng 7", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_1"},
	[131] = {name = "Trøc Mµng 8", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_2"},
	[132] = {name = "Trøc Mµng 9", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_3"},
	[133] = {name = "B¡c Minh 1", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_4"},
	[134] = {name = "B¡c Minh 2", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_5"},
	[135] = {name = "B¡c Minh 3", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_6"},
	[136] = {name = "B¡c Minh 4", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_7"},
	[137] = {name = "B¡c Minh 5", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_8"},
	[138] = {name = "B¡c Minh 6", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_9"},
	[139] = {name = "B¡c Minh 7", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_10"},
	[140] = {name = "B¡c Minh 8", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_11"},
	[141] = {name = "B¡c Minh 9", icon = "set:P372_PetPossJian9 image:P372_PetPossJian9_12"},
[222] = {name = "CØu Vî H° 1", icon = "set:VHCV21 image:VHCV21_1"},	-- CY phu the (setup/cy_poss_install.py)
[223] = {name = "CØu Vî H° 2", icon = "set:VHCV21 image:VHCV21_2"},	-- CY phu the (setup/cy_poss_install.py)
[224] = {name = "CØu Vî H° 3", icon = "set:VHCV21 image:VHCV21_3"},	-- CY phu the (setup/cy_poss_install.py)
[225] = {name = "CØu Vî H° 4", icon = "set:VHCV21 image:VHCV21_4"},	-- CY phu the (setup/cy_poss_install.py)
[226] = {name = "CØu Vî H° 5", icon = "set:VHCV21 image:VHCV21_5"},	-- CY phu the (setup/cy_poss_install.py)
[227] = {name = "CØu Vî H° 6", icon = "set:VHCV21 image:VHCV21_6"},	-- CY phu the (setup/cy_poss_install.py)
[228] = {name = "CØu Vî H° 7", icon = "set:VHCV21 image:VHCV21_7"},	-- CY phu the (setup/cy_poss_install.py)
[229] = {name = "CØu Vî H° 8", icon = "set:VHCV21 image:VHCV21_8"},	-- CY phu the (setup/cy_poss_install.py)
[230] = {name = "CØu Vî H° 9", icon = "set:VHCV21 image:VHCV21_9"},	-- CY phu the (setup/cy_poss_install.py)
[142] = {name = "Du Long QL 1", icon = "set:VHGL1 image:VHGL1_1"},	-- CY phu the (setup/cy_poss_install.py)
[143] = {name = "Du Long QL 2", icon = "set:VHGL1 image:VHGL1_2"},	-- CY phu the (setup/cy_poss_install.py)
[144] = {name = "Du Long QL 3", icon = "set:VHGL1 image:VHGL1_3"},	-- CY phu the (setup/cy_poss_install.py)
[145] = {name = "Du Long QL 4", icon = "set:VHGL1 image:VHGL1_4"},	-- CY phu the (setup/cy_poss_install.py)
[146] = {name = "Du Long QL 5", icon = "set:VHGL1 image:VHGL1_5"},	-- CY phu the (setup/cy_poss_install.py)
[147] = {name = "Du Long QL 6", icon = "set:VHGL1 image:VHGL1_6"},	-- CY phu the (setup/cy_poss_install.py)
[148] = {name = "Du Long QL 7", icon = "set:VHGL1 image:VHGL1_7"},	-- CY phu the (setup/cy_poss_install.py)
[149] = {name = "Du Long QL 8", icon = "set:VHGL1 image:VHGL1_8"},	-- CY phu the (setup/cy_poss_install.py)
[150] = {name = "Du Long QL 9", icon = "set:VHGL1 image:VHGL1_9"},	-- CY phu the (setup/cy_poss_install.py)
[151] = {name = "Hoan Ði®p QL 1", icon = "set:VHGL1 image:VHGL1_11"},	-- CY phu the (setup/cy_poss_install.py)
[152] = {name = "Hoan Ði®p QL 2", icon = "set:VHGL1 image:VHGL1_12"},	-- CY phu the (setup/cy_poss_install.py)
[153] = {name = "Hoan Ði®p QL 3", icon = "set:VHGL1 image:VHGL1_13"},	-- CY phu the (setup/cy_poss_install.py)
[154] = {name = "Hoan Ði®p QL 4", icon = "set:VHGL1 image:VHGL1_14"},	-- CY phu the (setup/cy_poss_install.py)
[155] = {name = "Hoan Ði®p QL 5", icon = "set:VHGL1 image:VHGL1_15"},	-- CY phu the (setup/cy_poss_install.py)
[156] = {name = "Hoan Ði®p QL 6", icon = "set:VHGL1 image:VHGL1_16"},	-- CY phu the (setup/cy_poss_install.py)
[157] = {name = "Hoan Ði®p QL 7", icon = "set:VHGL1 image:VHGL1_17"},	-- CY phu the (setup/cy_poss_install.py)
[158] = {name = "Hoan Ði®p QL 8", icon = "set:VHGL1 image:VHGL1_18"},	-- CY phu the (setup/cy_poss_install.py)
[159] = {name = "Hoan Ði®p QL 9", icon = "set:VHGL1 image:VHGL1_19"},	-- CY phu the (setup/cy_poss_install.py)
[160] = {name = "Ti«m Uyên QL 1", icon = "set:VHGL1 image:VHGL1_21"},	-- CY phu the (setup/cy_poss_install.py)
[161] = {name = "Ti«m Uyên QL 2", icon = "set:VHGL1 image:VHGL1_22"},	-- CY phu the (setup/cy_poss_install.py)
[162] = {name = "Ti«m Uyên QL 3", icon = "set:VHGL1 image:VHGL1_23"},	-- CY phu the (setup/cy_poss_install.py)
[163] = {name = "Ti«m Uyên QL 4", icon = "set:VHGL1 image:VHGL1_24"},	-- CY phu the (setup/cy_poss_install.py)
[164] = {name = "Ti«m Uyên QL 5", icon = "set:VHGL1 image:VHGL1_25"},	-- CY phu the (setup/cy_poss_install.py)
[165] = {name = "Ti«m Uyên QL 6", icon = "set:VHGL1 image:VHGL1_26"},	-- CY phu the (setup/cy_poss_install.py)
[166] = {name = "Ti«m Uyên QL 7", icon = "set:VHGL1 image:VHGL1_27"},	-- CY phu the (setup/cy_poss_install.py)
[167] = {name = "Ti«m Uyên QL 8", icon = "set:VHGL1 image:VHGL1_28"},	-- CY phu the (setup/cy_poss_install.py)
[168] = {name = "Ti«m Uyên QL 9", icon = "set:VHGL1 image:VHGL1_29"},	-- CY phu the (setup/cy_poss_install.py)
[169] = {name = "Bång Tuyªt 1", icon = "set:VHGL1 image:VHGL1_31"},	-- CY phu the (setup/cy_poss_install.py)
[170] = {name = "Bång Tuyªt 2", icon = "set:VHGL1 image:VHGL1_32"},	-- CY phu the (setup/cy_poss_install.py)
[171] = {name = "Bång Tuyªt 3", icon = "set:VHGL1 image:VHGL1_33"},	-- CY phu the (setup/cy_poss_install.py)
[172] = {name = "Bång Tuyªt 4", icon = "set:VHGL1 image:VHGL1_34"},	-- CY phu the (setup/cy_poss_install.py)
[173] = {name = "Bång Tuyªt 5", icon = "set:VHGL1 image:VHGL1_35"},	-- CY phu the (setup/cy_poss_install.py)
[174] = {name = "Bång Tuyªt 6", icon = "set:VHGL1 image:VHGL1_36"},	-- CY phu the (setup/cy_poss_install.py)
[175] = {name = "Bång Tuyªt 7", icon = "set:VHGL1 image:VHGL1_37"},	-- CY phu the (setup/cy_poss_install.py)
[176] = {name = "Bång Tuyªt 8", icon = "set:VHGL1 image:VHGL1_38"},	-- CY phu the (setup/cy_poss_install.py)
[177] = {name = "Bång Tuyªt 9", icon = "set:VHGL1 image:VHGL1_39"},	-- CY phu the (setup/cy_poss_install.py)
[178] = {name = "Mai Hß½ng 1", icon = "set:VHGL1 image:VHGL1_41"},	-- CY phu the (setup/cy_poss_install.py)
[179] = {name = "Mai Hß½ng 2", icon = "set:VHGL1 image:VHGL1_42"},	-- CY phu the (setup/cy_poss_install.py)
[180] = {name = "Mai Hß½ng 3", icon = "set:VHGL1 image:VHGL1_43"},	-- CY phu the (setup/cy_poss_install.py)
[181] = {name = "Mai Hß½ng 4", icon = "set:VHGL1 image:VHGL1_44"},	-- CY phu the (setup/cy_poss_install.py)
[182] = {name = "Mai Hß½ng 5", icon = "set:VHGL1 image:VHGL1_45"},	-- CY phu the (setup/cy_poss_install.py)
[183] = {name = "Mai Hß½ng 6", icon = "set:VHGL1 image:VHGL1_46"},	-- CY phu the (setup/cy_poss_install.py)
[184] = {name = "Mai Hß½ng 7", icon = "set:VHGL1 image:VHGL1_47"},	-- CY phu the (setup/cy_poss_install.py)
[185] = {name = "Mai Hß½ng 8", icon = "set:VHGL1 image:VHGL1_48"},	-- CY phu the (setup/cy_poss_install.py)
[186] = {name = "Mai Hß½ng 9", icon = "set:VHGL1 image:VHGL1_49"},	-- CY phu the (setup/cy_poss_install.py)
[187] = {name = "Tinh Hà 1", icon = "set:VHGL1 image:VHGL1_51"},	-- CY phu the (setup/cy_poss_install.py)
[188] = {name = "Tinh Hà 2", icon = "set:VHGL1 image:VHGL1_52"},	-- CY phu the (setup/cy_poss_install.py)
[189] = {name = "Tinh Hà 3", icon = "set:VHGL1 image:VHGL1_53"},	-- CY phu the (setup/cy_poss_install.py)
[190] = {name = "Tinh Hà 4", icon = "set:VHGL1 image:VHGL1_54"},	-- CY phu the (setup/cy_poss_install.py)
[191] = {name = "Tinh Hà 5", icon = "set:VHGL1 image:VHGL1_55"},	-- CY phu the (setup/cy_poss_install.py)
[192] = {name = "Tinh Hà 6", icon = "set:VHGL1 image:VHGL1_56"},	-- CY phu the (setup/cy_poss_install.py)
[193] = {name = "Tinh Hà 7", icon = "set:VHGL1 image:VHGL1_57"},	-- CY phu the (setup/cy_poss_install.py)
[194] = {name = "Tinh Hà 8", icon = "set:VHGL1 image:VHGL1_58"},	-- CY phu the (setup/cy_poss_install.py)
[195] = {name = "Tinh Hà 9", icon = "set:VHGL1 image:VHGL1_59"},	-- CY phu the (setup/cy_poss_install.py)
[205] = {name = "Thüy Mµng 1", icon = "set:VHGL1 image:VHGL1_61"},	-- CY phu the (setup/cy_poss_install.py)
[206] = {name = "Thüy Mµng 2", icon = "set:VHGL1 image:VHGL1_62"},	-- CY phu the (setup/cy_poss_install.py)
[207] = {name = "Thüy Mµng 3", icon = "set:VHGL1 image:VHGL1_63"},	-- CY phu the (setup/cy_poss_install.py)
[208] = {name = "Thüy Mµng 4", icon = "set:VHGL1 image:VHGL1_64"},	-- CY phu the (setup/cy_poss_install.py)
[209] = {name = "Thüy Mµng 5", icon = "set:VHGL1 image:VHGL1_65"},	-- CY phu the (setup/cy_poss_install.py)
[210] = {name = "Thüy Mµng 6", icon = "set:VHGL1 image:VHGL1_66"},	-- CY phu the (setup/cy_poss_install.py)
[211] = {name = "Thüy Mµng 7", icon = "set:VHGL1 image:VHGL1_67"},	-- CY phu the (setup/cy_poss_install.py)
[212] = {name = "Thüy Mµng 8", icon = "set:VHGL1 image:VHGL1_68"},	-- CY phu the (setup/cy_poss_install.py)
[213] = {name = "Thüy Mµng 9", icon = "set:VHGL1 image:VHGL1_69"},	-- CY phu the (setup/cy_poss_install.py)
[214] = {name = "Thanh Loan 1", icon = "set:VHGL1 image:VHGL1_71"},	-- CY phu the (setup/cy_poss_install.py)
[215] = {name = "Thanh Loan 2", icon = "set:VHGL1 image:VHGL1_72"},	-- CY phu the (setup/cy_poss_install.py)
[216] = {name = "Thanh Loan 3", icon = "set:VHGL1 image:VHGL1_73"},	-- CY phu the (setup/cy_poss_install.py)
[217] = {name = "Thanh Loan 4", icon = "set:VHGL1 image:VHGL1_74"},	-- CY phu the (setup/cy_poss_install.py)
[218] = {name = "Thanh Loan 5", icon = "set:VHGL1 image:VHGL1_75"},	-- CY phu the (setup/cy_poss_install.py)
[219] = {name = "Thanh Loan 6", icon = "set:VHGL1 image:VHGL1_76"},	-- CY phu the (setup/cy_poss_install.py)
[220] = {name = "Thanh Loan 7", icon = "set:VHGL1 image:VHGL1_77"},	-- CY phu the (setup/cy_poss_install.py)
[221] = {name = "Thanh Loan 8", icon = "set:VHGL1 image:VHGL1_78"},	-- CY phu the (setup/cy_poss_install.py)
}

function P372Poss_Type(nBase, nID)
	if nID == nil or nID <= nBase then
		return nil
	end
	return P372Poss_Types[nID - nBase]
end

function P372Poss_Owned(t)
	for i = 1, table.getn(t.ids) do
		if Exterior:LuaFnIsHaveExterior(4, t.ids[i]) == 1 then
			return 1
		end
	end
	return 0
end

-- dong Exterior_Poss -> so thu tu loai moi (1..6), mau
function P372Poss_FromRow(nRow)
	for k = 1, table.getn(P372Poss_Types) do
		local t = P372Poss_Types[k]
		for i = 1, table.getn(t.ids) do
			if t.ids[i] == nRow then
				return k, i
			end
		end
	end
	return 0, 0
end

function PetHuanSe_TypeOwned(nID)
	local t = P372Poss_Type(g_P372Base, nID)
	if t ~= nil then
		return P372Poss_Owned(t)
	end
	return Exterior:LuaFnIsHaveExterior(g_ExteriorType, nID)
end

function PetHuanSe_P372Colors()
	local t = P372Poss_Type(g_P372Base, g_CurSelExteriorID)
	if t == nil then
		return 0
	end
	for i = 1, table.getn(t.ids) do
		if Exterior:LuaFnIsHaveExterior(g_ExteriorType, t.ids[i]) ~= 1 then
			g_Huanse_IconMaskList[i]:SetProperty("Image", "set:Face_04 image:Remind_Bak")
		end
		g_Huanse_IconList[i]:Show()
		g_Huanse_IconList[i]:SetProperty("NormalImage", t.icons[i])
		g_Huanse_IconList[i]:SetProperty("HoverImage", t.icons[i])
		g_Huanse_IconList[i]:SetToolTip(P372Poss_Rows[t.ids[i]].name)
	end
	return 1
end


function PetHuanSe_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("MONEY_CHANGE_EX",false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)
	-- this:RegisterEvent("PETPOSSSHOWUPDATE")
	this:RegisterEvent("ADJEST_UI_POS",false);
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);
	this:RegisterEvent("UPDATE_FAKE_OBJECT")
	this:RegisterEvent("RESET_ALLUI")				-- ??????, ????UI
	-- this:RegisterEvent("UPDATE_EXTERIOR",false)
	this:RegisterEvent("EXTERIOR_FUTI_VISUAL_INDEX",false)
	-- this:RegisterEvent("ADD_EXTERIOR",false)
	this:RegisterEvent("EXTERIOR_ID_CHANGED",false)
	
end

function PetHuanSe_OnLoad()
	g_Huanse_Frame_UnifiedPosition = PetHuanSe_Frame:GetProperty("UnifiedPosition")

	--chiªm ðßþc ngoÕi hình nhuµm màu ð° tiêu tên
	g_Huanse_IconList[1] = PetHuanSe_Icon0
	g_Huanse_IconList[2] = PetHuanSe_Icon1
	g_Huanse_IconList[3] = PetHuanSe_Icon2
	g_Huanse_IconList[4] = PetHuanSe_Icon3
	g_Huanse_IconList[5] = PetHuanSe_Icon4
	g_Huanse_IconList[6] = PetHuanSe_Icon5
	g_Huanse_IconList[7] = PetHuanSe_Icon6
	g_Huanse_IconList[8] = PetHuanSe_Icon7
	g_Huanse_IconList[9] = PetHuanSe_Icon8


	--chiªm ðßþc ngoÕi hình nhuµm màu mông h°ng ð° tiêu tên
	g_Huanse_IconMaskList[1] = PetHuanSe_Mask0
	g_Huanse_IconMaskList[2] = PetHuanSe_Mask1
	g_Huanse_IconMaskList[3] = PetHuanSe_Mask2
	g_Huanse_IconMaskList[4] = PetHuanSe_Mask3
	g_Huanse_IconMaskList[5] = PetHuanSe_Mask4
	g_Huanse_IconMaskList[6] = PetHuanSe_Mask5
	g_Huanse_IconMaskList[7] = PetHuanSe_Mask6
	g_Huanse_IconMaskList[8] = PetHuanSe_Mask7
	g_Huanse_IconMaskList[9] = PetHuanSe_Mask8

	--chiªm ðßþc ngoÕi hình nhuµm màu ðµng v¨ tiêu tên
	g_Huanse_IconAniList[1] = PetHuanSe_Animate0
	g_Huanse_IconAniList[2] = PetHuanSe_Animate1
	g_Huanse_IconAniList[3] = PetHuanSe_Animate2
	g_Huanse_IconAniList[4] = PetHuanSe_Animate3
	g_Huanse_IconAniList[5] = PetHuanSe_Animate4
	g_Huanse_IconAniList[6] = PetHuanSe_Animate5
	g_Huanse_IconAniList[7] = PetHuanSe_Animate6
	g_Huanse_IconAniList[8] = PetHuanSe_Animate7
	g_Huanse_IconAniList[9] = PetHuanSe_Animate8

	for i=1,g_Huanse_MaxColorCount do
		g_Huanse_IconList[i] : SetPushed(0)
		g_Huanse_IconList[i] : SetProperty("NormalImage","")
		g_Huanse_IconList[i] : SetProperty("HoverImage","")
		g_Huanse_IconList[i] : SetToolTip("")
		g_Huanse_IconMaskList[i] : SetProperty("Image", "")
		g_Huanse_IconMaskList[i] : SetToolTip("")
		g_Huanse_IconAniList[i] : SetProperty("Visible","False")
	end
end

function PetHuanSe_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 8893832) then  --????????
		--ðóng cØa liên h® m£t biên
		if(IsWindowShow("PetPossJian")) then
			CloseWindow("PetPossJian", true);
		end	
		local npcObjId = Get_XParam_INT(0)
		g_clientNpcId = DataPool : GetNPCIDByServerID(npcObjId)
		if g_clientNpcId == -1 then
			PushDebugMessage("Chßa phát hi®n NPC")
			PetHuanSe_CloseBtnClick()()
			return
		end
		
		this:CareObject( g_clientNpcId, 1, "PetHuanSe" )
		this:Show()
		PetHuanSe_OnShown()
	elseif( event == "ADJEST_UI_POS" ) then
		PetHuanSe_ResetPos()
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		PetHuanSe_ResetPos()
	elseif(event == "MONEY_CHANGE_EX" and this:IsVisible()) then
		PetHuanSe_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))		
	elseif(event == "MONEYJZ_CHANGE_EX" and this:IsVisible()) then
		PetHuanSe_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	-- elseif( event == "UPDATE_EXTERIOR") then
	-- 	--kích hoÕt Tân hoan m¥u hµi hÕ phát nên tin tÑc
	-- 	-- PushDebugMessage("UPDATE_EXTERIOR  xtyc")
	-- 	if tonumber(arg0) == g_ExteriorType then
	-- 		PetHuanSe_Update()
	-- 	end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 8893833) then  --????????
		PetHuanse_UpdateColorList()
	elseif( event == "UPDATE_FAKE_OBJECT" ) then	
		if( arg0 == "" and this:IsVisible() ) then
			FakeObj_SetCamera( "My_PetPossColorRate", 2,9)
		end
	elseif (event == "RESET_ALLUI") then				
		g_Huanse_YuanBaoPay = 1
	elseif (event == "EXTERIOR_ID_CHANGED") then
		PetHuanSe_Update()
	end

end

function PetHuanSe_YBPay_Clicked()
	if g_Huanse_YuanBaoPay==1 then
		g_Huanse_YuanBaoPay = 0
	else
		g_Huanse_YuanBaoPay = 1
	end
	PetHuanSe_YuanBaoPay_Button:SetCheck(g_Huanse_YuanBaoPay)
end

function PetHuanSe_OnShown()
	-- PushDebugMessage("PetHuanSe_OnShown  xtyc")
	PetHuanSe_FakeObject:SetFakeObject("")
	PetHuanSe_FakeObject:SetFakeObject("Exterior_Player")
	FakeObj_SetCamera( "Exterior_Player", 2,9)
	
	--nguyên bäo xác nh§n khuông uitrÕng thái
	if g_Huanse_YuanBaoPay == 1 or g_Huanse_YuanBaoPay == 0 then
		PetHuanSe_YuanBaoPay_Button:SetCheck(g_Huanse_YuanBaoPay)
	end
	--ð±i m¾i ti«n tài
	PetHuanSe_Money:SetProperty("MoneyNumber", g_Huanse_NeedMoney)
	local playerMoney = Player:GetData("MONEY")
	PetHuanSe_SelfMoney:SetProperty("MoneyNumber", playerMoney)
	local playerJZ = Player:GetData("MONEY_JZ")
	PetHuanSe_SelfJiaozi:SetProperty("MoneyNumber", playerJZ)

	--ð±i m¾i dung hþp ðµ li®t bi¬u
	PetHuanSe_SearchMode:ResetList()
	for i = 1, table.getn(PetHuanSe_CboSearchItem) do
		PetHuanSe_SearchMode:AddTextItem(PetHuanSe_CboSearchItem[i], i)
	end
	PetHuanSe_SearchMode:SetCurrentSelect(4)

	PetHuanSe_Update()
end

function PetHuanSe_Update()
	Exterior:LuaFnInitExteriorList(g_ExteriorType, 2)
	g_MaxBarNum = Exterior:LuaFnGetExteriorListCountEx(g_ExteriorType)
	g_P372Base = g_MaxBarNum	-- P372 phu the 3.72
	g_MaxBarNum = g_MaxBarNum + table.getn(P372Poss_Types)
	local cacheExteriorID = Exterior:LuaFnGetExteriorInUse(g_ExteriorType)
	-- PushDebugMessage("cacheExteriorID:"..tostring(cacheExteriorID))
	if cacheExteriorID > 0 then
		g_CurSelExteriorID = cacheExteriorID
	end
	local nP372 = P372Poss_FromRow(cacheExteriorID)	-- P372 phu the 3.72
	if nP372 > 0 then
		g_CurSelExteriorID = g_P372Base + nP372
	end
	local selectIndex = 1
	--trß¾c thanh l² h±ng hàng ð¥u bi¬u
	PetHuanSe_EquiptShapeList:ClearListBox()
	for index = 1, g_MaxBarNum do	-- P372 phu the 3.72: loai cuoi (Phung Linh) bi sot
		--local nExteriorID 	= Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, index - 1)
		-- PushDebugMessage("index:"..tostring(index))
		-- PushDebugMessage("nExteriorID:"..tostring(nExteriorID))
		local szPossName = g_Huanse_PetPossNameList[index]
		if	PetHuanSe_TypeOwned(index) == 1 then
			
			-- PushDebugMessage("nExteriorID:"..tostring(nExteriorID))
			szPossName = "#cfff263"..szPossName		--??
			PetHuanSe_EquiptShapeList:AddItem(szPossName, index)
			g_Huanse_IndexToExterior[index] = index
			if g_CurSelExteriorID == index then
				selectIndex = index
			end
		-- else
		-- 	szPossName = "#c808080"..szPossName	--màu xám
		end
		
	end
	for index = 1, g_MaxBarNum do
		--local nExteriorID 	= Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, index - 1)
		--PushDebugMessage(""..nExteriorID)
		local szPossName = g_Huanse_PetPossNameList[index]
		
		if	PetHuanSe_TypeOwned(index) ~= 1 then
		-- 	szPossName = "#cfff263"..szPossName		--màu vàng
		-- else
			szPossName = "#c808080"..szPossName	--??
			PetHuanSe_EquiptShapeList:AddItem(szPossName, index)
			g_Huanse_IndexToExterior[index] = index
		end
		
	end
	-- if cacheExteriorID == nExteriorID then
	-- 	PetHuanSe_EquiptShapeList:SetItemSelect(index - 1)
	-- end
	PetHuanSe_EquiptShapeList:SetItemSelectByItemID(selectIndex)
	PetHuanSe_ListBox_Selected()
end

--ði¬m ðánh bên trái listhoan m¥u khuông chuy®n ki®n
function PetHuanSe_ListBox_Selected()
	--nh§n ðßþc li®t bi¬u ch÷n hÕng
	local tempIndex = PetHuanSe_EquiptShapeList:GetFirstSelectItem()--???????
	g_CurSelExteriorID = g_Huanse_IndexToExterior[tempIndex]
	-- PushDebugMessage("g_CurSelExteriorID:"..tostring(g_CurSelExteriorID))
	--tham s¯ hæu hi®u tính phán ðoán
	if g_CurSelExteriorID <= 0 or g_CurSelExteriorID > g_MaxBarNum then 
		return
	end
	PetHuanse_UpdateColorList()
	--thông qua bên trái chiªm ðßþc tên tiªn hành lña ch÷n khi, cam ch¸u lña ch÷n ðang · sØ døng nhan s¡c
	-- local colorIndex = Exterior:LuaFnGetExteriorFutiVisualIndex()
	-- g_Huanse_CurColorIndex = colorIndex+1
	-- -- PushDebugMessage("colorIndex:"..tostring(colorIndex))
	 PetHuanSe_ColorBox_Selected(tempIndex)
	if g_CurSelExteriorID == 12 then
		PetHuanSe_shuoming_Info:SetText("#{DHLS_240611_108}")
	else 
		PetHuanSe_shuoming_Info:SetText("#{FTHS_120719_21}")
	end
end

--lña ch÷n phía bên phäi khác nhau nhan s¡c chiªm ðßþc
function PetHuanSe_ColorBox_Selected(value)
	-- PushDebugMessage("value:"..tostring(value))
	-- Exterior: LuaFnGetExteriorFutiVisualIndex()--thu hoÕch trß¾c m£t ðang · sØ døng hoan m¥u
	if value <= 0 or value > g_Huanse_MaxColorCount then
		return
	end
	g_Huanse_CurColorIndex = value
	for i=1, g_Huanse_MaxColorCount do
		if g_Huanse_CurColorIndex == i then
			g_Huanse_IconList[i]:SetPushed(1)--??????
		else
			g_Huanse_IconList[i]:SetPushed(0)--??????? 
		end
	end
	PetHuanSe_SearchMode_Changed()
end


--ð±i m¾i phía bên phäi nhan s¡c li®t bi¬u
function PetHuanse_UpdateColorList()
	for i=1, g_Huanse_MaxColorCount do
		g_Huanse_IconList[i] : SetProperty("NormalImage","")
		g_Huanse_IconList[i] : SetProperty("HoverImage","")
		g_Huanse_IconList[i] : SetToolTip("")
		g_Huanse_IconList[i] : Hide()
		-- g_Huanse_IconList[i] : SetProperty("Visible","False")
		g_Huanse_IconMaskList[i] : SetToolTip("")
		g_Huanse_IconMaskList[i] : SetProperty("Image", "")
	end	
	--bi¬u hi®n ð° tiêu
	-- PushDebugMessage("g_Huanse_MaxColorCount:"..tostring(g_Huanse_MaxColorCount))
	if PetHuanSe_P372Colors() == 1 then	-- P372 phu the 3.72
		return
	end
	local curCount = 0
	if g_CurSelExteriorID == 1 or g_CurSelExteriorID == 13 or g_CurSelExteriorID == 14 then  --???????????
		curCount = 1
	else
		curCount = g_Huanse_MaxColorCount
	end
	local ExteriorID = g_CurSelExteriorID
	if g_CurSelExteriorID >= 9 then
		ExteriorID = g_CurSelExteriorID +1
	end
	for i=1, curCount do
		-- PushDebugMessage("i:"..tostring(i))
		--thiªt trí icon
		if i == 1 then
			if	Exterior:LuaFnIsHaveExterior(g_ExteriorType, i) ~= 1 then
				g_Huanse_IconMaskList[i]:SetProperty("Image", "set:Face_04 image:Remind_Bak")
			end
		else
			g_CurVisualAX =  Exterior:LuaFnSetCurExteriorShareInfo("POSS", ExteriorID, i,1)
			if Exterior:LuaFnIsHaveExterior(g_ExteriorType, g_CurVisualAX) ~= 1 then
				g_Huanse_IconMaskList[i]:SetProperty("Image", "set:Face_04 image:Remind_Bak")		
			end
		end
		g_Huanse_IconList[i] : Show()
		local strImage 	= Exterior:LuaFnGetExteriorFutiInfo(g_CurSelExteriorID, "VisualIcon", i-1)
		g_Huanse_IconList[i] : SetProperty("NormalImage",strImage)
		g_Huanse_IconList[i] : SetProperty("HoverImage",strImage)
	end
	

end

function PetHuanSe_SearchMode_Changed()
	local str,nIndex = PetHuanSe_SearchMode:GetCurrentSelect()
	local ExteriorID = g_CurSelExteriorID
	if g_CurSelExteriorID >= 9 then
		ExteriorID = g_CurSelExteriorID +1
	end
	if nIndex ~= -1 then
		-- PushDebugMessage("str:"..tostring(str))
		--Model
		 PetHuanSe_FakeObject:SetFakeObject("")
		 PetHuanSe_FakeObject:SetFakeObject("DressPaint_Player")
		
		local modelId = Exterior:LuaFnSetCurExteriorShareInfo("POSS", ExteriorID, g_Huanse_CurColorIndex, 1) --g_CurSelExteriorID * 1000 + g_Huanse_CurColorIndex
		local t372 = P372Poss_Type(g_P372Base, g_CurSelExteriorID)	-- P372 phu the 3.72
		if t372 ~= nil then
			modelId = t372.ids[g_Huanse_CurColorIndex] or t372.ids[1]
		end
		Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", modelId, 1)
		Exterior:LuaFnUpdateExteriorPlayerData()
		FakeObj_SetCamera( "DressPaint_Player", 2,9)	
	end

end

--ði¬m ðánh'hoan m¥u'cái nút
function PetHuanSe_OK_Clicked()

	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{JJTZ_090826_26}")
		return
	end
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then	
		return
	end
	if Player:GetData("LEVEL") < 45 then
		PushDebugMessage("#{ZSYH_170111_41}")
		return
	end
	-- PushDebugMessage("#{JJTZ_090826_26}")
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("OnPetFuTiHuanSe")
	Set_XSCRIPT_ScriptID(889383)
	Set_XSCRIPT_Parameter(0, g_CurSelExteriorID)
	Set_XSCRIPT_Parameter(1, g_Huanse_YuanBaoPay)
	Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

--ði¬m ðánh ð±i m¾i cái nút
function PetHuanSe_Visual_Clicked()
	--hay không ðÕt t¾i C¤p 45
	if Player:GetData("LEVEL") < 45 then
		PushDebugMessage("#{FTWX_110511_13}")
		return
	end

	--phán ðoán ngß¶i ch½i hay không lña ch÷n 1 cái chiªm ðßþc nhan s¡c
	if g_Huanse_CurColorIndex <= 0 or g_Huanse_CurColorIndex > g_Huanse_MaxColorCount then
		PushDebugMessage("#{GXHDZ_141121_65}")
		return
	end

	--phán ðoán trß¾c m£t lña ch÷n ngoÕi hình hay không ðang · SÑ Døng Trung
	-- local colorIndex = Exterior:LuaFnGetExteriorFutiVisualIndex()
	-- if colorIndex+1 == g_Huanse_CurColorIndex then
	-- 	PushDebugMessage("#{GXHDZ_141121_66}")
	-- 	return
	-- end

	--Serverhµi lÕi phán ðoán này ðó ði«u ki®n

	-- hß¾ng phøc vø khí gæi ði ð±i m¾i tin tÑc
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnChangeHuanse")
		Set_XSCRIPT_ScriptID(889383)
		Set_XSCRIPT_Parameter(0, g_CurSelExteriorID) 
		Set_XSCRIPT_Parameter(1, g_Huanse_CurColorIndex) 
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end


function PetHuanSe_CloseBtnClick()
	this:Hide()
end

--Hiddensñ ki®n
function PetHuanSe_Close_Window()
	this:Hide()--??????? ?????
	g_Huanse_YuanBaoPay = PetHuanSe_YuanBaoPay_Button:GetCheck();
	PetHuanSe_FakeObject:SetFakeObject("")
	Exterior:LuaFnSetCurrentExteriorSetInfo("POSS", 0, 0)
	Exterior:LuaFnUpdateExteriorPlayerData()
	Exterior:LuaFnRestoreExteriorPlayerFittingData(0)	
	
	if(IsWindowShow("PetHuanSeJian")) then
		CloseWindow("PetHuanSeJian", true);
	end	
	g_Huanse_CurColorIndex = -1
	this:CareObject( g_clientNpcId, 0, "PetHuanSe" )
	g_clientNpcId = -1
end

--model turn left
function PetHuanSe_Pet_Modle_TurnLeft(start)
	--start
	if (start == 1 and CEArg:GetValue("MouseButton") == "LeftButton") then
		PetHuanSe_FakeObject:RotateBegin(-0.3)
	else
		PetHuanSe_FakeObject:RotateEnd()
	end
end

--model turn right
function PetHuanSe_Pet_Modle_TurnRight(start)
	--start
	if (start == 1 and CEArg:GetValue("MouseButton") == "LeftButton") then
		PetHuanSe_FakeObject:RotateBegin(0.3)
	else
		PetHuanSe_FakeObject:RotateEnd()
	end
end

function PetHuanSe_ResetPos()
	PetHuanSe_Frame:SetProperty("UnifiedPosition", g_Huanse_Frame_UnifiedPosition);
end

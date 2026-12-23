--!!!reloadscript =PetSoul_JiHuo

local g_PetSoul_JiHuo_Frame_UnifiedPosition

local g_clientNpcId = -1
local g_ExteriorType = 4 						--????

local g_InitList = 0
local g_NeedChangeScrollSize = 1

local g_MaxBarNum = 0
local g_BarList = {}
local g_CurSelExteriorID = 0					--???????ID??1??
local g_QualStr = {"#{SHRH_20220427_06}", "#{SHRH_20220427_05}", "#{SHRH_20220427_04}"}

--==================================
-- PetSoul_JiHuo_PreLoad
--==================================
function PetSoul_JiHuo_PreLoad()
	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("ADJEST_UI_POS", false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED", false)
	this:RegisterEvent("ADD_EXTERIOR", false)
end

--==================================
-- PetSoul_JiHuo_OnLoad
--==================================
function PetSoul_JiHuo_OnLoad()
	g_PetSoul_JiHuo_Frame_UnifiedPosition = PetSoul_JiHuo_Frame:GetProperty("UnifiedPosition")
	g_CurSelExteriorID = 0
end

function PetSoul_JiHuo_Frame_On_ResetPos()
	PetSoul_JiHuo_Frame:SetProperty("UnifiedPosition", g_PetSoul_JiHuo_Frame_UnifiedPosition)
end
--==================================
-- PetSoul_JiHuo_OnEvent
--==================================
function PetSoul_JiHuo_OnEvent(event)
	
	if event == "UI_COMMAND" then
		if tonumber(arg0) == 99990301 then			
			if this:IsVisible() then
				return
			end
			
			local npcObjId = Get_XParam_INT(0)
			g_clientNpcId = DataPool:GetNPCIDByServerID(npcObjId)
			if g_clientNpcId ~= -1 then
				this:CareObject(g_clientNpcId, 1, "PetSoul_JiHuo")
			end

			this:Show()
			PetSoul_JiHuo_OnShown()
		end
	elseif event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" then
		PetSoul_JiHuo_Frame_On_ResetPos()
	elseif event == "ADD_EXTERIOR" and this:IsVisible() then		
		if tonumber(arg0) == g_ExteriorType then
			PetSoul_JiHuo_UpdateList()
			PetSoul_JiHuo_ShowDetail()
		end
	end

end

function PetSoul_JiHuo_InitList()
	
	if g_InitList == 0 then		

		g_MaxBarNum = Exterior:LuaFnGetExteriorMaxCount(g_ExteriorType)		
		for i = 1, g_MaxBarNum do
			local bar = PetSoul_JiHuo_StyleList:AddChild("PetSoul_JiHuo_SuperListItem")
			bar:SetProperty("SuperBarButtonHover", "SuperBarHoverSection")
			g_BarList[i] = bar	
			bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction"):SetEvent("MouseLButtonDown", string.format("PetSoul_JiHuo_ItemClicked(%d)", i))
			bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction"):SetEvent("MouseMove", string.format("PetSoul_JiHuo_ItemMouseMove(%d)", i))
			bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction"):SetProperty("Empty", "False")
			bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction"):SetProperty("UseDefaultTooltip", "True")
		end
		g_InitList = 1
	end
end

function PetSoul_JiHuo_OnShown()
	
	g_NeedChangeScrollSize = 1
	
	PetSoul_JiHuo_InitList()	
	
--	g_CurSelExteriorID = Exterior:LuaFnGetExteriorInUse(g_ExteriorType)
	
	PetSoul_JiHuo_UpdateList()
	
	PetSoul_JiHuo_ShowDetail()
end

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

local g_JiHuoIds = {}
function PetSoul_JiHuo_AddBars(n)
	for i = g_MaxBarNum + 1, n do
		local bar = PetSoul_JiHuo_StyleList:AddChild("PetSoul_JiHuo_SuperListItem")
		bar:SetProperty("SuperBarButtonHover", "SuperBarHoverSection")
		g_BarList[i] = bar
		bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction"):SetEvent("MouseLButtonDown", string.format("PetSoul_JiHuo_ItemClicked(%d)", i))
		bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction"):SetEvent("MouseMove", string.format("PetSoul_JiHuo_ItemMouseMove(%d)", i))
		bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction"):SetProperty("Empty", "False")
		bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction"):SetProperty("UseDefaultTooltip", "True")
		g_MaxBarNum = i
		g_NeedChangeScrollSize = 1
	end
end

function PetSoul_JiHuo_P372SetItem(bar, nExteriorID)
	local r = P372Poss_Rows[nExteriorID]
	local ctrlAction = bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction")
	ctrlAction:SetProperty("NormalImage", r.icon)
	ctrlAction:SetProperty("HoverImage", r.icon)
	local strTemp = ScriptGlobal_Format("#{SHRH_20220427_02}", r.name)
	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, nExteriorID) == 1 then
		ctrlAction:SetToolTip(strTemp.."#r#{SHRH_20220427_03}")
		bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionLock"):Hide()
	else
		ctrlAction:SetToolTip(strTemp)
		bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionLock"):Show()
	end
	if g_CurSelExteriorID == nExteriorID then
		ctrlAction:SetPushed(1)
	else
		ctrlAction:SetPushed(0)
	end
	bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionTry"):Hide()
	bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionDef"):Hide()
end

function PetSoul_JiHuo_P372Detail()
	local r = P372Poss_Rows[g_CurSelExteriorID]
	if r == nil then
		return 0
	end
	PetSoul_JiHuo_SelectPoss:Show()
	PetSoul_JiHuo_SelectPoss:SetProperty("NormalImage", r.icon)
	PetSoul_JiHuo_SelectPoss:SetProperty("HoverImage", r.icon)
	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, g_CurSelExteriorID) == 1 then
		PetSoul_JiHuo_WarningText:SetText("#{SHRH_20220427_62}")
	else
		local name = LifeAbility:GetPrescr_Material(38002673)
		PetSoul_JiHuo_WarningText:SetText(ScriptGlobal_Format("#{SHRH_20220427_63}", r.name, name, "1", "50000"))
	end
	return 1
end

function PetSoul_JiHuo_UpdateList()
	
	Exterior:LuaFnInitExteriorList(g_ExteriorType, 2)

	local count = Exterior:LuaFnGetExteriorListCount(g_ExteriorType, 0)
	g_JiHuoIds = {}	-- P372 phu the 3.72: dong 103-141 game khong tra thi tu them
	local seen = {}
	for i = 1, count do
		g_JiHuoIds[i] = Exterior:LuaFnGetExteriorIDFromList(g_ExteriorType, i - 1)
		seen[g_JiHuoIds[i]] = 1
	end
	for k = 1, table.getn(P372Poss_Types) do
		local t = P372Poss_Types[k]
		for i = 1, table.getn(t.ids) do
			if seen[t.ids[i]] == nil then
				table.insert(g_JiHuoIds, t.ids[i])
			end
		end
	end
	count = table.getn(g_JiHuoIds)
	PetSoul_JiHuo_AddBars(count)

	for i = 1, g_MaxBarNum do
		PetSoul_JiHuo_SetItem(i, count)
	end
	
	if g_NeedChangeScrollSize == 1 then
		PetSoul_JiHuo_StyleList:RefreshLayout()
		g_NeedChangeScrollSize = 0
	end
	
	PetSoul_JiHuo_ShowDetail()
end

function PetSoul_JiHuo_SetItem(index, max_count)
	
	if g_BarList[index] == nil then
		return
	end
	
	if index > max_count then
		g_BarList[index]:Hide()
		return
	end
	
	local bar = g_BarList[index]
	bar:Show()
	
	local nExteriorID = g_JiHuoIds[index]	-- P372 phu the 3.72
	if P372Poss_Rows[nExteriorID] ~= nil then
		PetSoul_JiHuo_P372SetItem(bar, nExteriorID)
		return
	end
	local strName 	= Exterior:LuaFnGetExteriorPossInfo(nExteriorID, "Name")
	local strIcon 	= Exterior:LuaFnGetExteriorPossInfo(nExteriorID, "Icon")
	local strImage = GetIconFullName(strIcon)
	
	local strQual = ""
	local iQual = Exterior:LuaFnGetExteriorPossInfo(nExteriorID, "Quality")
	if iQual == 0 or iQual == 1 or iQual == 2 then
		strQual = g_QualStr[iQual + 1]
	end

	local ctrlAction = bar:GetSubItem("PetSoul_JiHuo_SuperListItemAction")
	if ctrlAction ~= nil then

		ctrlAction:SetProperty("NormalImage", strImage)
		ctrlAction:SetProperty("HoverImage", strImage)
		
		local strTemp = ScriptGlobal_Format("#{SHRH_20220427_02}", strName)
		if Exterior:LuaFnIsHaveExterior(g_ExteriorType, nExteriorID) == 1 then			
			ctrlAction:SetToolTip(strQual.."#r"..strTemp.."#r#{SHRH_20220427_03}")
		else
			ctrlAction:SetToolTip(strQual.."#r"..strTemp)
		end	
		
		if g_CurSelExteriorID == nExteriorID then
			ctrlAction:SetPushed(1)
		else
			ctrlAction:SetPushed(0)
		end
	end

	bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionTry"):Hide()
	bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionDef"):Hide()

	if nExteriorID == Exterior:LuaFnGetExteriorInUse(g_ExteriorType) then
		--trß¾c m£t ðang · trang b¸ Ðích
	--	bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionDef"):Show()
	end

	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, nExteriorID) == 1 then
		bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionLock"):Hide()
	else
		bar:GetSubItem("PetSoul_JiHuo_SuperListItemActionLock"):Show()
	end	

end

function PetSoul_JiHuo_SetItemSelected(nIndex)
	for i = 1, g_MaxBarNum do		
		if g_BarList[i] ~= nil then	
			local ctrlAction = g_BarList[i]:GetSubItem("PetSoul_JiHuo_SuperListItemAction")
			if ctrlAction ~= nil then
				if i == nIndex then
					ctrlAction:SetPushed(1)
					--g_BarList[i]:GetSubItem("PetSoul_JiHuo_SuperListItemActionTry"):Show()
					if Exterior:LuaFnGetExteriorInUse(g_ExteriorType) == g_CurSelExteriorID then
						g_BarList[i]:GetSubItem("PetSoul_JiHuo_SuperListItemActionTry"):Hide()
					end
				else
					ctrlAction:SetPushed(0)	
					g_BarList[i]:GetSubItem("PetSoul_JiHuo_SuperListItemActionTry"):Hide()
				end
			end
		end
	end
end

function PetSoul_JiHuo_ItemClicked(nIndex)
	
	local nExteriorID 	= g_JiHuoIds[nIndex]	
	if g_CurSelExteriorID == nExteriorID then
		return
	end	

	g_CurSelExteriorID = nExteriorID
	
	PetSoul_JiHuo_SetItemSelected(nIndex)
	
	PetSoul_JiHuo_ShowDetail()
end

function PetSoul_JiHuo_ShowDetail()
	
	if g_CurSelExteriorID == 0 then
		PetSoul_JiHuo_SelectPoss:Hide()
		PetSoul_JiHuo_WarningText:SetText("#{SHRH_20220427_61}")
		return
	end
	
	if PetSoul_JiHuo_P372Detail() == 1 then	-- P372 phu the 3.72
		return
	end
	local strName 	= Exterior:LuaFnGetExteriorPossInfo(g_CurSelExteriorID, "Name")
	local strIcon 	= Exterior:LuaFnGetExteriorPossInfo(g_CurSelExteriorID, "Icon")
	local strImage = GetIconFullName(strIcon)
	
	PetSoul_JiHuo_SelectPoss:Show()
	PetSoul_JiHuo_SelectPoss:SetProperty("NormalImage", strImage)
	PetSoul_JiHuo_SelectPoss:SetProperty("HoverImage", strImage)
	
	
	local need_money = Exterior:LuaFnGetExteriorPossInfo(g_CurSelExteriorID, "NeedMoney")
	local need_item = Exterior:LuaFnGetExteriorPossInfo(g_CurSelExteriorID, "NeedItem")
	local need_item_count = Exterior:LuaFnGetExteriorPossInfo(g_CurSelExteriorID, "NeedCount")
	
	local name, icon = LifeAbility:GetPrescr_Material(need_item)
	
	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, g_CurSelExteriorID) == 1 then
		PetSoul_JiHuo_WarningText:SetText("#{SHRH_20220427_62}")
	else
		local strTemp = ScriptGlobal_Format("#{SHRH_20220427_63}", strName, name, tostring(need_item_count), tostring(need_money))		
		PetSoul_JiHuo_WarningText:SetText(strTemp)
	end
end

function PetSoul_JiHuo_OK_Clicked()

	if g_CurSelExteriorID == 0 then
		PushDebugMessage("#{SHRH_20220427_45}")
		return
	end

	if Exterior:LuaFnIsHaveExterior(g_ExteriorType, g_CurSelExteriorID) == 1 then
		PushDebugMessage("#{SHRH_20220427_46}")
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("UnlockExteriorPoss")
		Set_XSCRIPT_ScriptID(999903)
		Set_XSCRIPT_Parameter(0, g_CurSelExteriorID)
		Set_XSCRIPT_Parameter(1, 0)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

function PetSoul_JiHuo_ItemMouseMove(nIndex)

end


function PetSoul_JiHuo_OnCancel()
	this:Hide()
end

function PetSoul_JiHuo_OnClose()
	this:Hide()	
end

function PetSoul_JiHuo_OnHidden()	
	PetSoul_JiHuo_CleanUp()
end

function PetSoul_JiHuo_CleanUp()
	g_CurSelExteriorID = 0
	this:CareObject(g_clientNpcId, 0, "PetSoul_JiHuo")
	g_clientNpcId = -1
end



if TLBB_JT_TAB == nil then
TLBB_JT_TAB = {
	["A"] = { "B\229ng c\244ng", { 21, 29, 43, 53, 71, 96, 129, 177, 238 } },
	["B"] = { "H\246a c\244ng", { 21, 29, 43, 53, 71, 96, 129, 177, 238 } },
	["C"] = { "Huy\171n c\244ng", { 21, 29, 43, 53, 71, 96, 129, 177, 238 } },
	["D"] = { "\208\181c c\244ng", { 21, 29, 43, 53, 71, 96, 129, 177, 238 } },
	["E"] = { "Gi\190i h\213n kh\237", { 694, 945, 1385, 1702, 2268, 3087, 4096, 5670, 6237 } },
	["F"] = { "Ngo\213i c\244ng", { 238, 324, 475, 584, 778, 1059, 1416, 1945, 2140 } },
	["G"] = { "N\181i c\244ng", { 238, 324, 475, 584, 778, 1059, 1416, 1945, 2140 } },
	["H"] = { "Ch\237nh x\225c", { 132, 180, 264, 325, 433, 589, 781, 1082, 1190 } },
	["I"] = { "Ch\237 m\213ng", { 2, 2, 3, 4, 5, 6, 8, 11, 13 } },
	["J"] = { "Th\226n ph\225p", { 6, 9, 13, 16, 21, 29, 39, 54, 60 } },
	["K"] = { "Th\172 l\241c", { 12, 16, 24, 30, 40, 55, 73, 101, 111 } },
	["L"] = { "Gi\190i h\213n sinh l\241c", { 1647, 1812, 2471, 3624, 4776, 5930, 8071, 10706, 13341 } },
	["M"] = { "Ngo\213i th\252", { 237, 322, 473, 581, 774, 1054, 1409, 1936, 2130 } },
	["N"] = { "N\181i th\252", { 237, 322, 473, 581, 774, 1054, 1409, 1936, 2130 } },
	["O"] = { "Tr\237 l\241c", { 12, 16, 24, 30, 40, 55, 73, 101, 111 } },
	["P"] = { "C\223\182ng l\241c", { 12, 16, 24, 30, 40, 55, 73, 101, 111 } },
	["Q"] = { "N\181i l\241c", { 12, 16, 24, 30, 40, 55, 73, 101, 111 } },
	["R"] = { "N\233 tr\225nh", { 44, 60, 88, 108, 144, 196, 260, 360, 396 } },
	["S"] = { "Kh\225ng ch\237 m\213ng", { 2, 2, 3, 4, 5, 6, 8, 11, 13 } },
	["T"] = { "T\164t c\228 thu\181c t\237nh", { 2, 3, 4, 5, 7, 10, 13, 18, 20 } },
}
end
if TLBB_JT_Calc == nil then
-- 02/12/2026: Tinh Thong tu chuoi creator "&T" (giong may chu HumanAttr::jingtong_get_int_attr)
function TLBB_JT_Parse(creator)
	if type(creator) ~= "string" then return nil end
	local _, _, k1, k2, k3, l1, l2, l3 = string.find(creator, "&T(%u)(%u)(%u)(%x%x)(%x%x)(%x%x)")
	if k1 == nil then return nil end
	return { k1, k2, k3 }, { tonumber(l1, 16) or 0, tonumber(l2, 16) or 0, tonumber(l3, 16) or 0 }
end
function TLBB_JT_Qual(q)
	q = tonumber(q) or 1
	if q > 100 then q = 9 elseif q > 10 then q = math.floor(q / 10) end
	if q < 1 then q = 1 end
	if q > 9 then q = 9 end
	return q
end
-- name, level, base, percent, value cua dong i (0..2)
function TLBB_JT_Calc(creator, qual, i)
	local ks, ls = TLBB_JT_Parse(creator)
	if ks == nil then return nil end
	local k = ks[i + 1]
	local t = TLBB_JT_TAB[k]
	if t == nil then return nil end
	local lv = ls[i + 1]
	local base = t[2][TLBB_JT_Qual(qual)] or 0
	return t[1], lv, base, lv, math.floor(base * lv / 100)
end
function TLBB_JT_IsWuju(creator)
	local ks = TLBB_JT_Parse(creator)
	if ks == nil then return 0 end
	for j = 1, 3 do
		if string.find("ABCDEFJ", ks[j], 1, 1) then return 1 end
	end
	return 0
end
function TLBB_JT_GetProp(bag, i)
	local a, b, c, d, e = PlayerPackage:GetEquipAttaProperty(bag, i)
	if a ~= nil and a ~= "" and b ~= nil then return a, b, c, d, e end
	local creator = PlayerPackage:GetAuthorInfoCreator(bag)
	local qual = PlayerPackage:LuaFnGetBagEquipQual(bag)
	local n, lv, base, pc, val = TLBB_JT_Calc(creator, qual, i)
	if n == nil then return a, b, c, d, e end
	return n, lv, base, pc, val
end
end

-- Normalize native Wuhun tooltip labels before the renderer reads #H/#B/#G.
local TLBB_WuhunTooltipNames={
    [string.lower("Bång Công (Lv1)")]=true,
    [string.lower("Bång Công (Lv2)")]=true,
    [string.lower("Bång Công (Lv3)")]=true,
    [string.lower("Bång Công (Lv4)")]=true,
    [string.lower("Bång Công (Lv5)")]=true,
    [string.lower("Bång Công (Lv6)")]=true,
    [string.lower("Bång Công (Lv7)")]=true,
    [string.lower("Bång Công (Lv8)")]=true,
    [string.lower("Bång Công (Lv9)")]=true,
    [string.lower("Bång Công (Lv10)")]=true,
    [string.lower("Kháng Bång (Lv1)")]=true,
    [string.lower("Kháng Bång (Lv2)")]=true,
    [string.lower("Kháng Bång (Lv3)")]=true,
    [string.lower("Kháng Bång (Lv4)")]=true,
    [string.lower("Kháng Bång (Lv5)")]=true,
    [string.lower("Kháng Bång (Lv6)")]=true,
    [string.lower("Kháng Bång (Lv7)")]=true,
    [string.lower("Kháng Bång (Lv8)")]=true,
    [string.lower("Kháng Bång (Lv9)")]=true,
    [string.lower("Kháng Bång (Lv10)")]=true,
    [string.lower("Höa Công (Lv1)")]=true,
    [string.lower("Höa Công (Lv2)")]=true,
    [string.lower("Höa Công (Lv3)")]=true,
    [string.lower("Höa Công (Lv4)")]=true,
    [string.lower("Höa Công (Lv5)")]=true,
    [string.lower("Höa Công (Lv6)")]=true,
    [string.lower("Höa Công (Lv7)")]=true,
    [string.lower("Höa Công (Lv8)")]=true,
    [string.lower("Höa Công (Lv9)")]=true,
    [string.lower("Höa Công (Lv10)")]=true,
    [string.lower("Kháng Höa (Lv1)")]=true,
    [string.lower("Kháng Höa (Lv2)")]=true,
    [string.lower("Kháng Höa (Lv3)")]=true,
    [string.lower("Kháng Höa (Lv4)")]=true,
    [string.lower("Kháng Höa (Lv5)")]=true,
    [string.lower("Kháng Höa (Lv6)")]=true,
    [string.lower("Kháng Höa (Lv7)")]=true,
    [string.lower("Kháng Höa (Lv8)")]=true,
    [string.lower("Kháng Höa (Lv9)")]=true,
    [string.lower("Kháng Höa (Lv10)")]=true,
    [string.lower("Huy«n Công (Lv1)")]=true,
    [string.lower("Huy«n Công (Lv2)")]=true,
    [string.lower("Huy«n Công (Lv3)")]=true,
    [string.lower("Huy«n Công (Lv4)")]=true,
    [string.lower("Huy«n Công (Lv5)")]=true,
    [string.lower("Huy«n Công (Lv6)")]=true,
    [string.lower("Huy«n Công (Lv7)")]=true,
    [string.lower("Huy«n Công (Lv8)")]=true,
    [string.lower("Huy«n Công (Lv9)")]=true,
    [string.lower("Huy«n Công (Lv10)")]=true,
    [string.lower("Kháng Huy«n (Lv1)")]=true,
    [string.lower("Kháng Huy«n (Lv2)")]=true,
    [string.lower("Kháng Huy«n (Lv3)")]=true,
    [string.lower("Kháng Huy«n (Lv4)")]=true,
    [string.lower("Kháng Huy«n (Lv5)")]=true,
    [string.lower("Kháng Huy«n (Lv6)")]=true,
    [string.lower("Kháng Huy«n (Lv7)")]=true,
    [string.lower("Kháng Huy«n (Lv8)")]=true,
    [string.lower("Kháng Huy«n (Lv9)")]=true,
    [string.lower("Kháng Huy«n (Lv10)")]=true,
    [string.lower("Ðµc Công (Lv1)")]=true,
    [string.lower("Ðµc Công (Lv2)")]=true,
    [string.lower("Ðµc Công (Lv3)")]=true,
    [string.lower("Ðµc Công (Lv4)")]=true,
    [string.lower("Ðµc Công (Lv5)")]=true,
    [string.lower("Ðµc Công (Lv6)")]=true,
    [string.lower("Ðµc Công (Lv7)")]=true,
    [string.lower("Ðµc Công (Lv8)")]=true,
    [string.lower("Ðµc Công (Lv9)")]=true,
    [string.lower("Ðµc Công (Lv10)")]=true,
    [string.lower("Kháng Ðµc (Lv1)")]=true,
    [string.lower("Kháng Ðµc (Lv2)")]=true,
    [string.lower("Kháng Ðµc (Lv3)")]=true,
    [string.lower("Kháng Ðµc (Lv4)")]=true,
    [string.lower("Kháng Ðµc (Lv5)")]=true,
    [string.lower("Kháng Ðµc (Lv6)")]=true,
    [string.lower("Kháng Ðµc (Lv7)")]=true,
    [string.lower("Kháng Ðµc (Lv8)")]=true,
    [string.lower("Kháng Ðµc (Lv9)")]=true,
    [string.lower("Kháng Ðµc (Lv10)")]=true,
    [string.lower("Bö qua kháng bång (Lv1)")]=true,
    [string.lower("Bö qua kháng bång (Lv2)")]=true,
    [string.lower("Bö qua kháng bång (Lv3)")]=true,
    [string.lower("Bö qua kháng bång (Lv4)")]=true,
    [string.lower("Bö qua kháng bång (Lv5)")]=true,
    [string.lower("Bö qua kháng bång (Lv6)")]=true,
    [string.lower("Bö qua kháng bång (Lv7)")]=true,
    [string.lower("Bö qua kháng bång (Lv8)")]=true,
    [string.lower("Bö qua kháng bång (Lv9)")]=true,
    [string.lower("Bö qua kháng bång (Lv10)")]=true,
    [string.lower("Bö qua kháng höa (Lv1)")]=true,
    [string.lower("Bö qua kháng höa (Lv2)")]=true,
    [string.lower("Bö qua kháng höa (Lv3)")]=true,
    [string.lower("Bö qua kháng höa (Lv4)")]=true,
    [string.lower("Bö qua kháng höa (Lv5)")]=true,
    [string.lower("Bö qua kháng höa (Lv6)")]=true,
    [string.lower("Bö qua kháng höa (Lv7)")]=true,
    [string.lower("Bö qua kháng höa (Lv8)")]=true,
    [string.lower("Bö qua kháng höa (Lv9)")]=true,
    [string.lower("Bö qua kháng höa (Lv10)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv1)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv2)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv3)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv4)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv5)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv6)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv7)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv8)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv9)")]=true,
    [string.lower("Bö qua kháng huy«n (Lv10)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv1)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv2)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv3)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv4)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv5)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv6)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv7)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv8)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv9)")]=true,
    [string.lower("Bö qua kháng ðµc (Lv10)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv1)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv2)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv3)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv4)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv5)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv6)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv7)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv8)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv9)")]=true,
    [string.lower("Giäm kháng bång ðªn âm (Lv10)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv1)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv2)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv3)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv4)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv5)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv6)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv7)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv8)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv9)")]=true,
    [string.lower("Giäm kháng höa ðªn âm (Lv10)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv1)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv2)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv3)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv4)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv5)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv6)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv7)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv8)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv9)")]=true,
    [string.lower("Giäm kháng huy«n ðªn âm (Lv10)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv1)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv2)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv3)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv4)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv5)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv6)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv7)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv8)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv9)")]=true,
    [string.lower("Giäm kháng ðµc ðªn âm (Lv10)")]=true
}
local TLBB_WuhunTooltipInitials={
    [string.lower("ång Công (Lv1)")]="B",
    [string.lower("ång Công (Lv2)")]="B",
    [string.lower("ång Công (Lv3)")]="B",
    [string.lower("ång Công (Lv4)")]="B",
    [string.lower("ång Công (Lv5)")]="B",
    [string.lower("ång Công (Lv6)")]="B",
    [string.lower("ång Công (Lv7)")]="B",
    [string.lower("ång Công (Lv8)")]="B",
    [string.lower("ång Công (Lv9)")]="B",
    [string.lower("ång Công (Lv10)")]="B",
    [string.lower("háng Bång (Lv1)")]="K",
    [string.lower("háng Bång (Lv2)")]="K",
    [string.lower("háng Bång (Lv3)")]="K",
    [string.lower("háng Bång (Lv4)")]="K",
    [string.lower("háng Bång (Lv5)")]="K",
    [string.lower("háng Bång (Lv6)")]="K",
    [string.lower("háng Bång (Lv7)")]="K",
    [string.lower("háng Bång (Lv8)")]="K",
    [string.lower("háng Bång (Lv9)")]="K",
    [string.lower("háng Bång (Lv10)")]="K",
    [string.lower("öa Công (Lv1)")]="H",
    [string.lower("öa Công (Lv2)")]="H",
    [string.lower("öa Công (Lv3)")]="H",
    [string.lower("öa Công (Lv4)")]="H",
    [string.lower("öa Công (Lv5)")]="H",
    [string.lower("öa Công (Lv6)")]="H",
    [string.lower("öa Công (Lv7)")]="H",
    [string.lower("öa Công (Lv8)")]="H",
    [string.lower("öa Công (Lv9)")]="H",
    [string.lower("öa Công (Lv10)")]="H",
    [string.lower("háng Höa (Lv1)")]="K",
    [string.lower("háng Höa (Lv2)")]="K",
    [string.lower("háng Höa (Lv3)")]="K",
    [string.lower("háng Höa (Lv4)")]="K",
    [string.lower("háng Höa (Lv5)")]="K",
    [string.lower("háng Höa (Lv6)")]="K",
    [string.lower("háng Höa (Lv7)")]="K",
    [string.lower("háng Höa (Lv8)")]="K",
    [string.lower("háng Höa (Lv9)")]="K",
    [string.lower("háng Höa (Lv10)")]="K",
    [string.lower("uy«n Công (Lv1)")]="H",
    [string.lower("uy«n Công (Lv2)")]="H",
    [string.lower("uy«n Công (Lv3)")]="H",
    [string.lower("uy«n Công (Lv4)")]="H",
    [string.lower("uy«n Công (Lv5)")]="H",
    [string.lower("uy«n Công (Lv6)")]="H",
    [string.lower("uy«n Công (Lv7)")]="H",
    [string.lower("uy«n Công (Lv8)")]="H",
    [string.lower("uy«n Công (Lv9)")]="H",
    [string.lower("uy«n Công (Lv10)")]="H",
    [string.lower("háng Huy«n (Lv1)")]="K",
    [string.lower("háng Huy«n (Lv2)")]="K",
    [string.lower("háng Huy«n (Lv3)")]="K",
    [string.lower("háng Huy«n (Lv4)")]="K",
    [string.lower("háng Huy«n (Lv5)")]="K",
    [string.lower("háng Huy«n (Lv6)")]="K",
    [string.lower("háng Huy«n (Lv7)")]="K",
    [string.lower("háng Huy«n (Lv8)")]="K",
    [string.lower("háng Huy«n (Lv9)")]="K",
    [string.lower("háng Huy«n (Lv10)")]="K",
    [string.lower("µc Công (Lv1)")]="Ð",
    [string.lower("µc Công (Lv2)")]="Ð",
    [string.lower("µc Công (Lv3)")]="Ð",
    [string.lower("µc Công (Lv4)")]="Ð",
    [string.lower("µc Công (Lv5)")]="Ð",
    [string.lower("µc Công (Lv6)")]="Ð",
    [string.lower("µc Công (Lv7)")]="Ð",
    [string.lower("µc Công (Lv8)")]="Ð",
    [string.lower("µc Công (Lv9)")]="Ð",
    [string.lower("µc Công (Lv10)")]="Ð",
    [string.lower("háng Ðµc (Lv1)")]="K",
    [string.lower("háng Ðµc (Lv2)")]="K",
    [string.lower("háng Ðµc (Lv3)")]="K",
    [string.lower("háng Ðµc (Lv4)")]="K",
    [string.lower("háng Ðµc (Lv5)")]="K",
    [string.lower("háng Ðµc (Lv6)")]="K",
    [string.lower("háng Ðµc (Lv7)")]="K",
    [string.lower("háng Ðµc (Lv8)")]="K",
    [string.lower("háng Ðµc (Lv9)")]="K",
    [string.lower("háng Ðµc (Lv10)")]="K",
    [string.lower("ö qua kháng bång (Lv1)")]="B",
    [string.lower("ö qua kháng bång (Lv2)")]="B",
    [string.lower("ö qua kháng bång (Lv3)")]="B",
    [string.lower("ö qua kháng bång (Lv4)")]="B",
    [string.lower("ö qua kháng bång (Lv5)")]="B",
    [string.lower("ö qua kháng bång (Lv6)")]="B",
    [string.lower("ö qua kháng bång (Lv7)")]="B",
    [string.lower("ö qua kháng bång (Lv8)")]="B",
    [string.lower("ö qua kháng bång (Lv9)")]="B",
    [string.lower("ö qua kháng bång (Lv10)")]="B",
    [string.lower("ö qua kháng höa (Lv1)")]="B",
    [string.lower("ö qua kháng höa (Lv2)")]="B",
    [string.lower("ö qua kháng höa (Lv3)")]="B",
    [string.lower("ö qua kháng höa (Lv4)")]="B",
    [string.lower("ö qua kháng höa (Lv5)")]="B",
    [string.lower("ö qua kháng höa (Lv6)")]="B",
    [string.lower("ö qua kháng höa (Lv7)")]="B",
    [string.lower("ö qua kháng höa (Lv8)")]="B",
    [string.lower("ö qua kháng höa (Lv9)")]="B",
    [string.lower("ö qua kháng höa (Lv10)")]="B",
    [string.lower("ö qua kháng huy«n (Lv1)")]="B",
    [string.lower("ö qua kháng huy«n (Lv2)")]="B",
    [string.lower("ö qua kháng huy«n (Lv3)")]="B",
    [string.lower("ö qua kháng huy«n (Lv4)")]="B",
    [string.lower("ö qua kháng huy«n (Lv5)")]="B",
    [string.lower("ö qua kháng huy«n (Lv6)")]="B",
    [string.lower("ö qua kháng huy«n (Lv7)")]="B",
    [string.lower("ö qua kháng huy«n (Lv8)")]="B",
    [string.lower("ö qua kháng huy«n (Lv9)")]="B",
    [string.lower("ö qua kháng huy«n (Lv10)")]="B",
    [string.lower("ö qua kháng ðµc (Lv1)")]="B",
    [string.lower("ö qua kháng ðµc (Lv2)")]="B",
    [string.lower("ö qua kháng ðµc (Lv3)")]="B",
    [string.lower("ö qua kháng ðµc (Lv4)")]="B",
    [string.lower("ö qua kháng ðµc (Lv5)")]="B",
    [string.lower("ö qua kháng ðµc (Lv6)")]="B",
    [string.lower("ö qua kháng ðµc (Lv7)")]="B",
    [string.lower("ö qua kháng ðµc (Lv8)")]="B",
    [string.lower("ö qua kháng ðµc (Lv9)")]="B",
    [string.lower("ö qua kháng ðµc (Lv10)")]="B",
    [string.lower("iäm kháng bång ðªn âm (Lv1)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv2)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv3)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv4)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv5)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv6)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv7)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv8)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv9)")]="G",
    [string.lower("iäm kháng bång ðªn âm (Lv10)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv1)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv2)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv3)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv4)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv5)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv6)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv7)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv8)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv9)")]="G",
    [string.lower("iäm kháng höa ðªn âm (Lv10)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv1)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv2)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv3)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv4)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv5)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv6)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv7)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv8)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv9)")]="G",
    [string.lower("iäm kháng huy«n ðªn âm (Lv10)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv1)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv2)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv3)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv4)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv5)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv6)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv7)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv8)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv9)")]="G",
    [string.lower("iäm kháng ðµc ðªn âm (Lv10)")]="G"
}
local function TLBB_FixWuhunTooltip(text)
    if type(text) ~= "string" then return text end
    return (string.gsub(text,"(#c%x%x%x%x%x%x)(#?)([^#\r\n]-%([Ll][Vv]%s*%d+%))",function(color,extra,label)
        local key=string.lower(label)
        if TLBB_WuhunTooltipNames[key] then return color..label end
        local initial=TLBB_WuhunTooltipInitials[key]
        if initial then return color..initial..label end
        return color..extra..label
    end))
end
local TLBB_CLSets = {
	{ name = "Tr\249ng L\226u Thi\234n Th\223\189ng", bonus = 1, slots = {
		{ "Tr\249ng L\226u \208\190i", { "Tr\249ng L\226u \208ai" } },
		{ "Tr\249ng L\226u Gi\190i", { "Ch\226n-Tr\249ng L\226u Gi\190i", "Tr\249ng L\226u Gi\190i" } },
		{ "Tr\249ng L\226u Li\234n", { "Ch\226n.Tr\249ng L\226u Li\234n", "Tr\249ng L\226u Li\234n" } },
		{ "Tr\249ng L\226u Ng\247c", { "Ch\226n-Tr\249ng L\226u Ng\247c", "Tr\249ng L\226u Ng\247c" } },
		{ "Tr\249ng L\226u Ki\234n", { "Tr\249ng L\226u Ki\234n Si\234u C\164p", "Ch\226n Tr\249ng L\226u Ki\234n", "Tr\249ng L\226u Ki\234n" } },
	} },
	{ name = "Tr\249ng L\226u Thi\234n H\241u", bonus = 0, slots = {
		{ "Tr\249ng L\226u Gi\225p", { "Ch\226n-Tr\249ng L\226u Gi\225p", "Tr\249ng L\226u Gi\225p" } },
		{ false, { "Ch\226n-Tr\249ng L\226u \208ai", "Tr\249ng L\226u \208ai" } },
	} },
}
local function TLBB_CLEsc(s)
	return (string.gsub(s, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1"))
end
-- 02/12/2026: khoi bo Trung Lau hien nhu TTL (1 dong / vi tri, dem vi tri dang mac; Thien Thuong + (n-1) dong mien khong che 5%)
local function TLBB_CLLineEnd(text, p)
	local s1, e1 = string.find(text, "^\r?\n", p)
	if not s1 then s1, e1 = string.find(text, "^#r", p) end
	return s1, e1
end
local function TLBB_FixChongLouSet(text)
	if type(text) ~= "string" then return text end
	for si = 1, table.getn(TLBB_CLSets) do
		local set = TLBB_CLSets[si]
		local hs, he, pieces = string.find(text, TLBB_CLEsc(set.name) .. "%s*%(%s*(%d+)%s*/%s*%d+%s*%)")
		if hs and hs > 8 and string.find(string.sub(text, hs - 8, hs - 1), "^#c%x%x%x%x%x%x$") then
			local hcolor = string.sub(text, hs - 8, hs - 1)
			local pos = he + 1
			local worn = {}
			local grey = nil
			local sep = nil
			local count = 0
			local tlen = string.len(text)
			while true do
				local s1, e1 = TLBB_CLLineEnd(text, pos)
				if not s1 then break end
				local p2 = e1 + 1
				local color = ""
				local cs, ce = string.find(text, "^#c%x%x%x%x%x%x", p2)
				if cs then color = string.sub(text, cs, ce); p2 = ce + 1 end
				local hit = nil
				local hitEnd = nil
				for k = 1, table.getn(set.slots) do
					local ms = set.slots[k][2]
					for m = 1, table.getn(ms) do
						local nm = ms[m]
						local after = p2 + string.len(nm)
						if string.sub(text, p2, after - 1) == nm then
							local nx = string.sub(text, after, after + 1)
							if after > tlen or nx == "#r" or string.sub(nx, 1, 1) == "\n" or string.sub(nx, 1, 1) == "\r" then
								if hitEnd == nil or after - 1 > hitEnd then hit = k; hitEnd = after - 1 end
							end
						end
					end
				end
				if hit == nil then break end
				if sep == nil then sep = string.sub(text, s1, e1) end
				if color == hcolor then
					worn[hit] = 1
				elseif grey == nil and color ~= "" then
					grey = color
				end
				count = count + 1
				pos = hitEnd + 1
			end
			if count > 0 and sep ~= nil then
				-- bo cac dong "mien khong che" plugin in ngay sau khoi mon (se dung lai)
				if set.bonus == 1 then
					while true do
						local s1, e1 = TLBB_CLLineEnd(text, pos)
						if not s1 then break end
						local nx = string.find(text, "\r?\n", e1 + 1)
						local nr = string.find(text, "#r", e1 + 1, 1)
						local le = tlen + 1
						if nx and nx < le then le = nx end
						if nr and nr < le then le = nr end
						local line = string.sub(text, e1 + 1, le - 1)
						if string.find(line, "JPZB_20101122", 1, 1) or string.find(line, "mi\173n kh\175ng ch\170", 1, 1) then
							pos = le
						else
							break
						end
					end
				end
				local n = 0
				local total = 0
				local body = ""
				for k = 1, table.getn(set.slots) do
					if set.slots[k][1] then
						total = total + 1
						if worn[k] then n = n + 1 end
						body = body .. sep .. (worn[k] and hcolor or (grey or "#c605c4f")) .. set.slots[k][1]
					end
				end
				if set.bonus == 1 then
					-- so mon that (may chu dem tung mon, 2 nhan / 2 ho phu tinh rieng) = so dau trong "( x/y )" goc; toi da 5 -> 4 dong
					local pc = tonumber(pieces) or n
					if pc < n then pc = n end
					if pc > 5 then pc = 5 end
					for j = 2, pc do
						body = body .. sep .. "#{JPZB_20101122_01}"
					end
				end
				local header = string.gsub(string.sub(text, hs, he), "%(%s*%d+%s*/%s*%d+%s*%)", "( " .. n .. "/" .. total .. " )")
				text = string.sub(text, 1, hs - 1) .. header .. body .. string.sub(text, pos)
			end
		end
	end
	return text
end

-- 02/12/2026: them khoi Vo cu / Phong cu Tinh Thong khi creator co "&T" ma chuoi goc chua co (Trung Lau ma TTL)
local function TLBB_FixJingTong(text, author, qual)
	if type(text) ~= "string" or TLBB_JT_Parse(author) == nil then return text end
	if string.find(text, "Tinh Th\244ng", 1, 1) or string.find(text, "ZBSX_130625_8", 1, 1) then return text end
	local sep = "#r"
	if string.find(text, "\n", 1, 1) then sep = "\n" end
	local blk = (TLBB_JT_IsWuju(author) == 1) and "#{ZBSX_130625_81}" or "#{ZBSX_130625_80}"
	for i = 0, 2 do
		local n, lv, base, pc, val = TLBB_JT_Calc(author, qual, i)
		if n == nil then
			blk = blk .. sep .. "#{ZBSX_130625_82}"
		else
			blk = blk .. sep .. "#cff66cc" .. n .. " +" .. val .. " #c009933(Ðã giäi ¤n " .. pc .. "%, c¤p " .. lv .. ")"
		end
	end
	-- chen truoc khoi bo Trung Lau neu co, khong thi them cuoi
	local at = nil
	if TLBB_CLSets ~= nil then
		for si = 1, table.getn(TLBB_CLSets) do
			local p = string.find(text, TLBB_CLSets[si].name, 1, 1)
			if p and (at == nil or p < at) then at = p end
		end
	end
	if at ~= nil then
		local s = at
		if s > 8 and string.find(string.sub(text, s - 8, s - 1), "^#c%x%x%x%x%x%x$") then s = s - 8 end
		return string.sub(text, 1, s - 1) .. blk .. sep .. string.sub(text, s)
	end
	if text == "" then return blk end
	return text .. sep .. blk
end
local CU_MONEY			= 1	-- ?
local CU_GOODBAD		= 2	-- ???
local CU_MORALPOINT	= 3	-- ???
local CU_TICKET			= 4 -- ???
local CU_YUANBAO		= 5	-- ??
local CU_ZENGDIAN		= 6 -- ??
local CU_MENPAI_POINT	= 7 -- ?????
local CU_MONEYJZ		= 8 -- ??
local CU_BIND_YUANBAO	= 9 -- ????
local CU_GIFTTOKEN	= 10 -- ??
local CU_LIJIN			= 11 --??

local g_NewAuthorInfo = ""
local g_pos1;
local g_pos2;
local g_PurpleColor = "#c9107e1";
local g_BlueColor   = "#c00ccff";
local g_YellowColor = "#cfeff95";
local g_GreenColor	= "#c5bc257";
local g_FitTxt; 
local g_FitTitle;
local g_Fit9Txt; 
local g_Fit9Title;
local g_Stars;		
local g_StarsNum = 0;
local nJingCuiType  = 0
local nJingCui = {0,0,0,0,0,0,0,0,0,0}
local g_nUnlockingTimeNeeded = 259200;
local Descinfo_x = {}
StrongEquipPoint = {
[0] = { Tooltip = "Hoan sÑc vû khí" },
[1] = { Tooltip = "Phiªn" },
[2] = { Tooltip = "Ð½n Ðoän" },
[3] = { Tooltip = "Song Ðoän" },
[4] = { Tooltip = "Ðao Búa" },
[5] = { Tooltip = "Thß½ng B±ng" },
[6] = { Tooltip = "Khuyên" },
[7] = { Tooltip = "Nõ" },
[8] = { Tooltip = "Trß¶ng Trßþng" },
[9] = { Tooltip = "Long Vån" },
[10] = { Tooltip = "Ám Khí" },
[11] = { Tooltip = "Gi¾i Chï" },
[12] = { Tooltip = "Hµ Phù" },
[13] = { Tooltip = "Hµ Uy¬n" },
[14] = { Tooltip = "HÕng Liên" },
[15] = { Tooltip = "Võ H°n" },
[16] = { Tooltip = "Hµ Kiên" },
[17] = { Tooltip = "Hài" },
[18] = { Tooltip = "Mão" },
[19] = { Tooltip = "Hµ Thü" },
[20] = { Tooltip = "Y Phøc" },
[21] = { Tooltip = "Yêu Ðai" },
[22] = { Tooltip = "Hào Hi®p „n" },
}

xSrtong = {
[0] = { Tooltip = "Hoan sÑc vû khí" },
[1] = { Tooltip = "Phiªn" },
[2] = { Tooltip = "Ð½n Ðoän" },
[3] = { Tooltip = "Song Ðoän" },
[4] = { Tooltip = "Ðao Búa" },
[5] = { Tooltip = "Thß½ng B±ng" },
[6] = { Tooltip = "Khuyên" },
[7] = { Tooltip = "Nõ" },
[8] = { Tooltip = "Trß¶ng Trßþng" },
[9] = { Tooltip = "Long Vån" },
[10] = { Tooltip = "Ám Khí" },
[11] = { Tooltip = "Gi¾i Chï" },
[12] = { Tooltip = "Hµ Phù" },
[13] = { Tooltip = "Hµ Uy¬n" },
[14] = { Tooltip = "HÕng Liên" },
[15] = { Tooltip = "Võ H°n" },
[16] = { Tooltip = "Hµ Kiên" },
[17] = { Tooltip = "Hài" },
[18] = { Tooltip = "Mão" },
[19] = { Tooltip = "Hµ Thü" },
[20] = { Tooltip = "Y Phøc" },
[21] = { Tooltip = "Yêu Ðai" },
[22] = { Tooltip = "Hào Hi®p „n" },
}

local nLPGemMsg = {} --????
nLPGemMsg["A"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Gi¾i hÕn sinh lñc","Gi¾i hÕn sinh lñc  + ",2069,210}
nLPGemMsg["B"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Cß¶ng lñc","Cß¶ng lñc  + ",20,2}
nLPGemMsg["C"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Nµi lñc","Nµi lñc  + ",20,2}
nLPGemMsg["D"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Th¬ lñc","Th¬ lñc  + ",20,2}
nLPGemMsg["E"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Trí lñc","Trí lñc  + ",20,2}
nLPGemMsg["F"]={"#-53#cDA161AChu Tß¾c Bäo Châu - Thân pháp","Thân pháp  + ",20,2}
nLPGemMsg["G"]={"#-55#GThanh Long Bäo Châu - Bång công","Bång công  + ",25,3}
nLPGemMsg["H"]={"#-55#GThanh Long Bäo Châu - Höa công","Höa công  + ",25,3}
nLPGemMsg["I"]={"#-55#GThanh Long Bäo Châu - Huy«n công","Huy«n công  + ",25,3}
nLPGemMsg["J"]={"#-55#GThanh Long Bäo Châu - Ðµc công","Ðµc công  + ",25,3}
nLPGemMsg["K"]={"#-54#BHuy«n Vû Bäo Châu - Kháng Bång","Kháng Bång  + ",4,1}
nLPGemMsg["L"]={"#-54#BHuy«n Vû Bäo Châu - Kháng Höa","Kháng Höa  + ",4,1}
nLPGemMsg["M"]={"#-54#BHuy«n Vû Bäo Châu - Kháng Huy«n","Kháng Huy«n  + ",4,1}
nLPGemMsg["N"]={"#-54#BHuy«n Vû Bäo Châu - Kháng Ðµc","Kháng Ðµc  + ",4,1}
nLPGemMsg["O"]={"#-56#YBÕch H± Bäo Châu - Nµi công","Nµi công  + ",148,24}
nLPGemMsg["P"]={"#-56#YBÕch H± Bäo Châu - NgoÕi công","NgoÕi công  + ",148,24}
nLPGemMsg["Q"]={"#-56#YBÕch H± Bäo Châu - Nµi thü","Nµi thü  + ",162,28}
nLPGemMsg["R"]={"#-56#YBÕch H± Bäo Châu - NgoÕi thü","NgoÕi thü  + ",162,28}
nLPGemMsg["S"]={"#-56#YBÕch H± Bäo Châu - Chính xác","Chính xác  + ",155,26}
nLPGemMsg["T"]={"#-56#YBÕch H± Bäo Châu - Né tránh","Né tránh  + ",42,10}
local HXY_EffectTime = {"0.1","0.2","0.3","0.4","0.5","0.6","0.7","0.8","0.9","1.0","1.1","1.2","1.3","1.4","1.5","1.6","1.7","1.8","1.9","2.0"}

local EquipAttrDataTab = {
	{"{equip_attr_maxhp}","A"},
	{"{equip_attr_maxmp}","B"},
	{"{equip_attr_attack_cold}","C"},
	{"{equip_attr_attack_fire}","D"},
	{"{equip_attr_attack_light}","E"},
	{"{equip_attr_attack_poison}","F"},
	{"{equip_attr_attack_p}","G"},
	{"{equip_attr_attack_m}","H"},
	{"{equip_attr_defence_p}","I"},
	{"{equip_attr_defence_m}","J"},
	{"{equip_attr_hit}","K"},
	{"{equip_attr_miss}","L"},
	{"{equip_attr_2attack}","M"},
	{"{equip_attr_str}","N"},
	{"{equip_attr_spr}","O"},
	{"{equip_attr_con}","P"},
	{"{equip_attr_int}","Q"},
	{"{equip_attr_dex}","R"},
	{"{equip_yuliu}","T"},
	{"{equip_attr_all}","S"},
	{"{equip_attr_resistother_cold}","U"},--??????
	{"{equip_attr_resistother_fire}","V"},
	{"{equip_attr_resistother_light}","W"},
	{"{equip_attr_resistother_poison}","X"}
}

function g_GetUnlockingStr ( nUnlockElapsedTime )
	local nLeftTime = g_nUnlockingTimeNeeded - nUnlockElapsedTime;
	local strLeftTime = "";
		
	if( nLeftTime <= 0 ) then
		strLeftTime = "Giäi khóa thành công! Vui lòng ðång nh§p lÕi ho£c chuy¬n cänh ð¬ chính thÑc m· khóa.";
	else
		nLeftTime = math.ceil( nLeftTime/3600 );
		if( nLeftTime >= 24 ) then
			strLeftTime = ""..math.floor(nLeftTime/24).." Ngày";
			nLeftTime = math.mod(nLeftTime,24);
		end
		if( nLeftTime > 0 ) then 
			strLeftTime = strLeftTime.." "..nLeftTime.." gi¶";					
		end
		
		strLeftTime = strLeftTime.." næa s¨ chính thÑc m· khóa";
	end
	
	return strLeftTime;
end

function SuperTooltip_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("SHOW_SUPERTOOLTIP");
	this:RegisterEvent("UPDATE_SUPERTOOLTIP");
	
end

function SuperTooltip_OnLoad()
	SuperTooltip_StaticPart_Money:SetClippedByParent(0);
	SuperTooltip_StaticPart_Money_JiaoZi:SetClippedByParent(0);
	g_Stars={
				SuperTooltip_StaticPart_Star1,
				SuperTooltip_StaticPart_Star2,
				SuperTooltip_StaticPart_Star3,
				SuperTooltip_StaticPart_Star4,
				SuperTooltip_StaticPart_Star5,
				SuperTooltip_StaticPart_Star6,
				SuperTooltip_StaticPart_Star7,
				SuperTooltip_StaticPart_Star8,
				SuperTooltip_StaticPart_Star9,
		};
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	Descinfo_x[1] = "Hµ Kiên"
	Descinfo_x[2] = "Hài"
	Descinfo_x[3] = "Mão"
	Descinfo_x[4] = "Hµ Thü"
	Descinfo_x[5] = "Y Phøc"
	Descinfo_x[6] = "Yêu Ðai"

	Descinfo_x[21] = "Phiªn"
	Descinfo_x[22] = "Ð½n Ðoän"
	Descinfo_x[23] = "Song Ðoän"
	Descinfo_x[24] = "Ðao Búa"
	Descinfo_x[25] = "Thß½ng B±ng"
	Descinfo_x[26] = "Khuyên"
	Descinfo_x[27] = "Ám Khí"
	Descinfo_x[28] = "Gi¾i Chï"
	Descinfo_x[29] = "Hµ Phù"
	Descinfo_x[30] = "Hµ Uy¬n"
	Descinfo_x[31] = "Long Vån"
	Descinfo_x[32] = "LoÕi Ðàn"
	Descinfo_x[33] = "HÕng Liên"
	Descinfo_x[34] = "Võ H°n"
	Descinfo_x[35] = "Th¤t tình nhçn"
	
	g_FitTxt = SuperTooltip_StaticPart_QH2;
	g_FitTitle = SuperTooltip_StaticPart_QH1
	g_FitTxt:Hide();
	g_FitTitle:Hide();
	g_Fit9Title = SuperTooltip_StaticPart_QL1
	g_Fit9Txt = SuperTooltip_StaticPart_QL2;
	g_Fit9Title:Hide();
	g_Fit9Txt:Hide();
	--AxTrace(0, 2, "LoadSuperTooltips");
end										
function SuperTooltip_GetDescLx(typeDesc)
	if not typeDesc or typeDesc == "" then
		return 0,""
	end
	local descpos = 0
	local lxval = ""
	local curdesc = string.sub(typeDesc,9)
	for i,j in Descinfo_x do
		if j == curdesc then
			descpos = i
			if descpos <= 20 then
				lxval = "FC"
			elseif descpos <= 50 then
				lxval = "CC"
			end
			break
		end
	end
	return descpos,lxval;
end
function SuperTooltip_OnEvent(event)

--	SuperTooltip_StaticPart_Money:Hide();
	if(event == "SHOW_SUPERTOOLTIP") then
		if( arg0 == "1" and SuperTooltips:IsPresent()) then
			
			SuperTooltips:SendAskItemInfoMsg();
			if(SuperTooltip_Update()==1) then
				g_pos1, g_pos2 = _SuperTooltip_:PositionSelf(arg2, arg3, arg4, arg5);	
				g_left = arg2;
				g_top  = arg3;
				g_right = arg4;
				g_bottom = arg5;

				this:Show();
			end;
			return;
		elseif ( arg0 == "4" and SuperTooltips:IsPresent()) then
			nStarsRunesType = tonumber(arg1)
			g_mCmpWndCount = tonumber(arg2)
			
			 if nStarsRunesType == 1 then
			 	 PushEvent("UI_COMMAND",2021122502,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				 this:Hide();
			 	 return;
			 elseif nStarsRunesType == 2 then
			 	PushEvent("UI_COMMAND",2021122504,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				this:Hide();
			 	return;
			 elseif nStarsRunesType == 3 then
			 	PushEvent("UI_COMMAND",2021122503,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				this:Hide();
			 	return;
			elseif nStarsRunesType == 4 then
				
			 	PushEvent("UI_COMMAND",2022122555,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				this:Hide();
			 	return;
			elseif nStarsRunesType == 5 then
			 	PushEvent("UI_COMMAND",2021122556,g_mCmpWndCount,g_left, g_top, g_right, g_bottom)
				this:Hide();
			 	return;
			 end
		else
			this:Hide();
			return;

		end
	end
	if(event == "UPDATE_SUPERTOOLTIP") then
		if(this:IsVisible() and SuperTooltips:IsPresent()) then
			SuperTooltip_Update();
			_SuperTooltip_:PositionSelf(0, 0, g_pos1, g_pos2);
			return;
		end;
	end
	
end

-- 03/12/2026: tooltip Huyen Hon - Game.exe long khoa vao #{WH_210223_59/60} nen hien "%s0 sat thuong tang %s1% *? 5.55}".
-- Thay ca doan bang chu that; loai sat thuong co dinh theo kieu Huyen Hon (WuhunWgLevel cot effecttype).
local TLBB_WHWGEff = { ["Linh C½ Dao Bàn"] = "Nµi công", ["Lßu Ly Kim Trän"] = "NgoÕi công", ["Thß½ng Häi Du Lân"] = "Bång",
	["Phßþng Vû Sa Hoa"] = "Höa", ["Huy«n Liên ÐÕo Änh"] = "Huy«n", ["CØu U Tr¤m Ðïnh"] = "Ðµc" }
local function TLBB_FixWHWGOne(text, eff, keys, mk)
	for _, key in keys do
		local guard = 0
		while guard < 4 do
			guard = guard + 1
			local a = string.find(text, key, 1, true)
			if not a then break end
			local b1, b2, num = string.find(text, "[^%w_](%d+%.?%d*)}", a + string.len(key))
			if not b1 then b1, b2, num = string.find(text, "(%d+%.%d+)}", a) end
			if not b1 or b1 - a > 160 then break end
			text = string.sub(text, 1, a - 1) .. mk(eff, num) .. string.sub(text, b2 + 1)
		end
	end
	return text
end
local function TLBB_FixWHWGTooltip(text, title)
	if type(text) ~= "string" then return text end
	if not string.find(text, "WH_210223_", 1, true) and not string.find(text, "%s0 sát thß½ng", 1, true) then return text end
	local eff = ""
	if type(title) == "string" then
		for nm, e in TLBB_WHWGEff do
			if string.find(title, nm, 1, true) then eff = e .. " " end
		end
	end
	text = TLBB_FixWHWGOne(text, eff, { "#{WH_210223_59", "%s0 sát thß½ng tång %s1%" },
		function(e, n) if tonumber(n) == 0 then return "Sát thß½ng: không tång chï s¯" end return e .. "sát thß½ng tång " .. n .. "%" end)
	text = TLBB_FixWHWGOne(text, eff, { "#{WH_210223_60", "Nh§n %s0 sát thß½ng giäm %s1%" },
		function(e, n) if tonumber(n) == 0 then return "Sát thß½ng nh§n: không giäm" end return "Nh§n " .. e .. "sát thß½ng giäm " .. n .. "%" end)
	return text
end
TLBB_PetEquipTypeDesc = {
	["Tr\226n Th\250 Di\174n Gi\225p"] = 1,
	["Tr\226n Th\250 H\181 Ph\249"] = 1,
	["Tr\226n Th\250 Th\172 Gi\225p"] = 1,
	["Tr\226n Th\250 V\251 Kh\237"] = 1,
	["Tr\226n th\250 h\213ng quy\172n"] = 1,
	["Tr\226n th\250 th\250 h\176n"] = 1,
	["\213\228\202\222\187\164\183\251"] = 1,
	["\213\228\202\222\195\230\188\215"] = 1,
	["\213\228\202\222\202\222\187\234"] = 1,
	["\213\228\202\222\204\229\188\215"] = 1,
	["\213\228\202\222\206\228\198\247"] = 1,
	["\213\228\202\222\207\238\200\166"] = 1,
}

function TLBB_IsPetEquipTypeDesc(s)
	if s == nil then return nil end
	for k, v in pairs(TLBB_PetEquipTypeDesc) do
		if string.find(s, k, 1, 1) then return 1 end
	end
	return nil
end

function SuperTooltip_Update()
		-- trß¾c thanh Khï¿½ng trß¾c kia biï¿½u hiï¿½n vï¿½n tï¿½
		SuperTooltip_ClearText();
		
		local typeDesc = SuperTooltips:GetTypeDesc();
		local descpos,Desctype = SuperTooltip_GetDescLx(typeDesc);
		local nGemHoleCounts = SuperTooltips:GetGemHoleCounts();
		local nMoney1, szMoneyDesc1 = SuperTooltips:GetMoney1();
		local nMoney2, szMoneyDesc2 = SuperTooltips:GetMoney2();
		local szPropertys = SuperTooltips:GetPropertys();
		szPropertys = TLBB_FixWuhunTooltip(szPropertys);
		szPropertys = TLBB_FixChongLouSet(szPropertys);
		szPropertys = TLBB_FixJingTong(szPropertys, SuperTooltips:GetAuthorInfo(), SuperTooltips:GetEquipQual());
		local szAuthor = SuperTooltips:GetAuthorInfo();
		local szExplain = SuperTooltips:GetExplain();
		local Newlx = SuperTooltips:GetDesc1();
		local unLockingElapsedTime	=SuperTooltips:GetPUnlockElapsedTime();
		local IsProtectd	=SuperTooltips:GetDesc5();
		local nYuanbaotrade = SuperTooltips:GetYuanbaoTradeFlag();
		local ItemTitle = SuperTooltips:GetTitle()
		szPropertys = TLBB_FixWHWGTooltip(szPropertys, ItemTitle)
		szExplain = TLBB_FixWHWGTooltip(szExplain, ItemTitle)
		local nGoodsProtect = SuperTooltips:GetGoodsProtect_Goods();
		local Item = SuperTooltips:LuaFnGetItemTips()
		local bShowExplainExtra = SuperTooltips:LuaFnIsShowExplainExtra()
		local nItemLevel = SuperTooltips:LuaFnGetItemLevelTips()
		local nXinZhen,XinZhenID = SuperTooltips:LuaFnGetItemXinZhen()
		--ban ï¿½u khï¿½ng tï¿½n tï¿½i bï¿½ phï¿½n
		local nEquipMasterFlag = 0
		if TLBB_MonthCardActive == 1 then
			nEquipMasterFlag = 1
		end
		
		local nEquiMasterText = ""
		if nXinZhen ~= 0 then
			PushEvent("SHOW_SUPERTOOLTIP",4,nXinZhen,XinZhenID)
			return
		end
		
		local infantpos1,infantxpos1 = string.find(ItemTitle, "Ði¬n t¸ch -")
		if  infantpos1 ~= nil and  infantxpos1 ~= nil then
			PushEvent("SHOW_SUPERTOOLTIP",2,ItemTitle)
			return
		end	
		
		local nIsSectTalent = SuperTooltips:IsSectTalent();
		if nIsSectTalent == 1 then
			return SuperTooltip_ShowSectTalent()
		end
		
		----------------------------------------------------------------------
		--biï¿½u hiï¿½n trï¿½ng thï¿½i tï¿½nh ï¿½u
		local toDisplay = "";
		
		if(SuperTooltips:GetTitle()~="" and SuperTooltips:GetIconName()~="")then
			toDisplay = toDisplay .."SuperTooltip_PageHeader";
		end
		
		--cï¿½n thï¿½a giï¿½i khï¿½a thï¿½i gian
		if( IsProtectd == "1" and unLockingElapsedTime ~= 0) then
			toDisplay = toDisplay .. ";SuperTooltip_UnlockingTimePart";
		end

		
		--hï¿½n nï¿½a loï¿½i hï¿½nh miï¿½u tï¿½
		if( typeDesc ~= nil) then 
			local ZYPos1,ZYPos2 = string.find(ItemTitle, "Chân [Nn]guyên *%-")
			local ZYPos3,ZYPos4 = string.find(ItemTitle, "H°n [Nn]guyên *%-")	
			if  ZYPos1 == nil and ZYPos2 == nil and ZYPos3 == nil and ZYPos4 == nil then
				toDisplay = toDisplay .. ";SuperTooltip_ShortDesc";
			end
		end
		
		--nguyï¿½n bï¿½o giao dï¿½ch
		if (nYuanbaotrade == 0) then
			toDisplay = toDisplay .. ";SuperTooltip_StaticPart_Yuanbaojiaoyi";
			SuperTooltip_StaticPart_Yuanbaojiaoyi:SetText("#{YBSC_100111_87}");
		elseif (nYuanbaotrade == 2) then
			toDisplay = toDisplay .. ";SuperTooltip_StaticPart_Yuanbaojiaoyi";
			SuperTooltip_StaticPart_Yuanbaojiaoyi:SetText("#{YBSC_100111_88}");
		end
		
		--bï¿½o thï¿½ch bï¿½ phï¿½n
		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0 ) then 
			toDisplay = toDisplay .. ";SuperTooltip_GemPart";
		end
		--tiï¿½n tï¿½i 1
		if( nMoney1 ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip_MoneyPart";
		end

		--tiï¿½n tï¿½i 2
		if(nMoney2 ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip_MoneyPart_2";
		end
		
		--cao cï¿½p bï¿½o hï¿½
		if nGoodsProtect == 1 then
			toDisplay = toDisplay .. ";SuperTooltip_Protect_Text";
		end
		if  nEquipMasterFlag == 1 then
			toDisplay = toDisplay .. ";SuperTooltip_Notice";
		end
		if nEquipMasterFlag == 1 and nItemLevel > 10 then
			local nNeedLevel = nItemLevel - 10
			if nNeedLevel <= 0 then
				nNeedLevel = 1
			end
			nEquiMasterText = string.format("#c00ccffC¤p trang b¸ giäm xu¯ng %d ( Bách Binh Tinh Thông )",nNeedLevel)
		end
		if nEquipMasterFlag == 1 then
			SuperTooltip_BaiBingJingTong_Text:SetText(nEquiMasterText)
		else
			SuperTooltip_BaiBingJingTong_Text:SetText("")
		end
		local nShowSkillID = SuperTooltips:LuaGetShowSkillID();
		if nShowSkillID ~= nil and nShowSkillID ~= -1 then
			local nMenPai = Player:GetData("MEMPAI")
			local nCheck,nLestTseid,szLevelDes = DataPool:Lua_CheckSectSkillDesc(nShowSkillID,nMenPai);
			if nCheck > 0 then
				local nDATE = Split(szLevelDes,";")
				local nTab = table.getn(nDATE) 
				local nTeb = ""
				if nTab == 2 then
					nTeb = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]))
				elseif nTab == 3 then
					nTeb = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]),tonumber(nDATE[3]))
				else
					nTeb = string.format(nLestTseid,tonumber(nDATE[1]))
				end
				szPropertys = szExplain;
				szExplain = "Bí kÛ hi®u quä #r"..nTeb
			end
		end
		if nShowSkillID >= 3216 and  nShowSkillID <= 3221 then
			local nSectId, nLogicType, nAddSkill, nSectLevel, nName, nSubTalentType = DataPool:GetSectEquipSkill()
			szExplain = Lua_GetSectDesc(0,nSectLevel-1, 2,nSectId)
		end
		--thuï¿½c tï¿½nh
		if(szPropertys ~= nil or bShowExplainExtra == 1) then 
			toDisplay = toDisplay .. ";SuperTooltip_Property";
		else
			local ZYPos1,ZYPos2 = string.find(ItemTitle, "Chân [Nn]guyên *%-")
			local ZYPos3,ZYPos4 = string.find(ItemTitle, "H°n [Nn]guyên *%-")
			if  ZYPos1 ~= nil and ZYPos2 ~= nil then
				toDisplay = toDisplay .. ";SuperTooltip_Property";
			end
			if  ZYPos3 ~= nil and ZYPos4 ~= nil then
				toDisplay = toDisplay .. ";SuperTooltip_Property";
			end
		end

		--tï¿½c giï¿½
		if(szAuthor ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip_Manufacturer_Frame";
		end
		if bShowExplainExtra == 1 then
			toDisplay = toDisplay .. ";SuperTooltip_Armor"
		end
		--kï¿½ lï¿½i giï¿½i thï¿½ch
		toDisplay = toDisplay .. ";SuperTooltip_Explain";

		--biï¿½u hiï¿½n lï¿½p rï¿½p nï¿½i dung
		if(toDisplay=="") then
			this:Hide();
			return 0;
		end;
		-- --thu hoï¿½ch vï¿½t phï¿½m cï¿½p bï¿½c
		-- local nItemLevel = 1
		-- local nLevelPos1, nLevelPos2 = string. Find(Newlx, " cï¿½p bï¿½c: ")
		-- if nLevelPos1 ~= nil and nLevelPos2 ~= nil then
			-- LEVEL_SPLIT_DATA = Split(Newlx,":")
			-- nItemLevel = tonumber(LEVEL_SPLIT_DATA[2])
		-- end
		AxTrace( 8,0,toDisplay );
		_SuperTooltip_:SetProperty("PageElements",  toDisplay);
		
		----------------------------------------------------------------------
		--biï¿½u hiï¿½n Tï¿½n nï¿½i dung
		SuperTooltip_StaticPart_Title:SetText(SuperTooltips:GetTitle());
		SuperTooltip_StaticPart_Item1:SetText(SuperTooltips:GetDesc1());
		SuperTooltip_StaticPart_Item2:SetText(SuperTooltips:GetDesc2());
		SuperTooltip_StaticPart_Item3:SetText(SuperTooltips:GetDesc3());
		SuperTooltip_StaticPart_Item4:SetText(SuperTooltips:GetDesc4());
		--SuperTooltip_StaticPart_Item5:SetText(SuperTooltips:GetDesc5());
		local szDesc6 = SuperTooltips:GetDesc6();
		if szDesc6 then
   		 szDesc6 = string.gsub(szDesc6, "´©´ÌÉËº¦", "Sát thß½ng Xuyên Thích")
   		 szDesc6 = string.gsub(szDesc6, "´©´Ì·ÀÓù", "Xuyên Thích Phòng Ngñ")

		end
		
		if TLBB_IsPetEquipTypeDesc(typeDesc) then
			szDesc6 = "" -- do Tran Thu: Game.exe hien xuyen thich gia (doc tu chat nhu cap cuong hoa)
		end
		SuperTooltip_StaticPart_Item6:SetText(szDesc6);
		SuperTooltip_StaticPart_Icon:SetImage(SuperTooltips:GetIconName());
		if typeDesc ~= nil then
			typeDesc = string.gsub(typeDesc, "Ê±×°", "Th¶i trang ");
		end
		SuperTooltip_ShortDesc_Text:SetText(typeDesc);
		-- biï¿½u hiï¿½n ï¿½iï¿½u vï¿½n
		local dwIcon = SuperTooltips:GetDiaowenIcon1()
		if (dwIcon ~= nil and dwIcon ~= "") then
			SuperTooltip_StaticPart_DW:Show()
			SuperTooltip_StaticPart_DW:SetProperty("Image", dwIcon)
		end
		local dwIconEx = SuperTooltips:GetDiaowenIcon2()
		if (dwIconEx ~= nil and dwIconEx ~= "") then
			SuperTooltip_StaticPart_DW1:Show()
			SuperTooltip_StaticPart_DW1:SetProperty("Image", dwIconEx)
		end
		
		if( T300Func:IsNoDifOpen(0) == 1) then--??
			SuperTooltip_StaticPart_Gem1BK:Show()
			SuperTooltip_StaticPart_Gem2BK:Show()
			SuperTooltip_StaticPart_Gem3BK:Show()
			SuperTooltip_StaticPart_Gem4BK:Show()
		else
			SuperTooltip_StaticPart_Gem1BK:Hide()
			SuperTooltip_StaticPart_Gem2BK:Hide()
			SuperTooltip_StaticPart_Gem3BK:Hide()
			SuperTooltip_StaticPart_Gem4BK:Hide()
		end

		if( T300Func:IsNoDifOpen(1) == 1) then--??
			SuperTooltip_StaticPart_DWBK:Show()
		else
			SuperTooltip_StaticPart_DWBK:Hide()
		end
		if (IsProtectd == "1" and unLockingElapsedTime ~= 0) then		
			local strLeftTime = g_GetUnlockingStr(unLockingElapsedTime);		
			SuperTooltip_UnlockingTimePart:SetText("#b#cFFFF00"..strLeftTime);
			SuperTooltip_StaticPart_Icon_Protected : SetProperty("Image","set:CommonFrame6 image:NewLock");
		else
			SuperTooltip_UnlockingTimePart:SetText("");
			SuperTooltip_StaticPart_Icon_Protected : SetProperty("Image","set:UIIcons image:Icon_Lock");
		end
		
		if nGoodsProtect == 1 then
			SuperTooltip_Protect_Text:SetText("#{GDWPBH_090507_4}")
		else
			SuperTooltip_Protect_Text:SetText("")
		end
	
		
		--tongxi modify biï¿½u hiï¿½n sao
		--AxTrace( 5,0,StrongLevel );
		local qual =SuperTooltips:GetEquipQual();
	
		if(type(qual) == "number" and tonumber(qual)>0)then
			g_StarsNum = tonumber(qual);
			local nByQual = tonumber(qual);
			local starNum = 0;
			local nFit = 0;
			if nByQual > 100 then
				starNum = 8
				nFit = math.mod(nByQual,100)
				g_Fit9Txt:SetText("" .. nFit .. "/20")
				g_Fit9Title:Show();
				g_Fit9Txt:Show();
				g_FitTitle:Hide()
				g_FitTxt:Hide()
			elseif nByQual > 10 then
				starNum = math.floor(nByQual / 10);
				nFit = math.mod(nByQual, 10)
				if starNum < 8 then
					g_FitTxt:SetText("" .. nFit .. "/9")
					g_FitTitle:Show();
					g_FitTxt:Show();
				else
					g_FitTitle:Hide();
					g_FitTxt:Hide();
				end
				g_Fit9Title:Hide();
				g_Fit9Txt:Hide();
			else
				starNum = nByQual
				g_FitTitle:Hide()
				g_FitTxt:Hide()
				g_Fit9Title:Hide();
				g_Fit9Txt:Hide();
			end
			if(starNum<10) then
				for i=1,starNum do
					--AxTrace( 5,0,StrongLevel.."hehe" );
					if starNum <=4 then
						g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
					else
						g_Stars[i]:SetProperty("Animate", "Animate_Star");
					end
					g_Stars[i]:Show();
				end;
				for i=starNum+1, 9 do
					g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
					g_Stars[i]:Show();
				end
			end;
		end;
		if(IsProtectd=="1") then
			SuperTooltip_StaticPart_Icon_Protected:Show();
		end;
		--ï¿½m khï¿½ chuyï¿½n dï¿½ng
		 local Darks = SuperTooltips:GetDarks()
		 if Darks == 1 then
			local StarsNum,nDarkLYDuAttr = SuperTooltips:GetDarkPropertys()
			SuperTooltip_ShowStar(StarsNum);
		 end
		--modify end
		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0) then
			AxTrace(5,1,"nGemHoleCounts="..nGemHoleCounts)
			if(nGemHoleCounts > 0) then 
				SuperTooltip_StaticPart_Gem1:Show();
			end
			
			if(nGemHoleCounts > 1) then 
				SuperTooltip_StaticPart_Gem2:Show();
			end
			
			if(nGemHoleCounts > 2) then 
				SuperTooltip_StaticPart_Gem3:Show();
			end
			
			if(nGemHoleCounts > 3) then 
				SuperTooltip_StaticPart_Gem4:Show();
			end
			
			
			local gemIcon = SuperTooltips:GetGemIcon1();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem1:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon2();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem2:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon3();
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem3:SetProperty("ShortImage", gemIcon);
			end
			
			gemIcon = SuperTooltips:GetGemIcon4();
			
			AxTrace(5,5,"gemIcon="..gemIcon)
			if(gemIcon ~= "") then
				SuperTooltip_StaticPart_Gem4:SetProperty("ShortImage", gemIcon);
			end
			
		end
		if(nMoney1 ~= nil)  then
			SuperTooltip_StaticPart_Money_Text:SetText(szMoneyDesc1);
			SetupMoneyPart(1,nMoney1);
			
		end		
		if(nMoney2 ~= nil)  then
			SuperTooltip_StaticPart_Money_Text_2:SetText(szMoneyDesc2);
			SetupMoneyPart(2,nMoney2);
		end
		
		
		if(szAuthor ~= nil) then
			SuperTooltip_Manufacturer:SetText(szAuthor);
		end
		if( szAuthor ~= nil) then
    	local agname = string.find(szAuthor, "&")	
			if agname ~= nil then
				local mytypeDesc = string.sub(szAuthor,1,agname-1)
				SuperTooltip_Manufacturer:SetText(mytypeDesc);
				SuperTooltip_Manufacturer_Frame:Show()
			else
				SuperTooltip_Manufacturer:SetText(szAuthor);
			end	
		end
		
		local Is_Equip_SL = 0
		if typeDesc ~= nil then
			for i= 10,21 do
				if i ~= 15 and i ~= 10 then
					local Pos1_SL,Pos2_SL = string.find(typeDesc, StrongEquipPoint[i].Tooltip)
					if Pos1_SL ~= nil and Pos2_SL ~= nil then
						Is_Equip_SL = 1
					end
				end
			end
		end
		
		local nZhiZunEquipType,nZhiZunAddPer,nZhiZunLevel = SuperTooltips:GetEquipZhiZunType();
		SuperTooltip_StaticPart_ZhiZun:SetText("")
		SuperTooltip_StaticPart_Title:Show()
		SuperTooltip_StaticPart_Title1:Hide()
		SuperTooltip_StaticPart_Title2:Hide()
		SuperTooltip_StaticPart_Animate:Hide()
			
		if nZhiZunEquipType == 1 then
			SuperTooltip_StaticPart_Title:Hide()
			SuperTooltip_StaticPart_Title2:Hide()
			SuperTooltip_StaticPart_Animate:Show()
			SuperTooltip_StaticPart_Title1:Show()
			SuperTooltip_StaticPart_Title1:SetText("#W#b[Vß½ng Quy«n]"..SuperTooltips:GetTitle())
			SuperTooltip_StaticPart_Animate:SetProperty("Animate" , "ZhiZun_Flash_Small")
		elseif nZhiZunEquipType == 2 then
			SuperTooltip_StaticPart_Title:Hide()
			SuperTooltip_StaticPart_Title2:Show()
			SuperTooltip_StaticPart_Animate:Show()
			SuperTooltip_StaticPart_Title1:Hide()
			SuperTooltip_StaticPart_Title2:SetText("#Y#b[Thiên ÐÕo]"..SuperTooltips:GetTitle())
			SuperTooltip_StaticPart_Animate:SetProperty("Animate" , "SuperEquip_Big")		
		else
			SuperTooltip_StaticPart_Title:Show()
			SuperTooltip_StaticPart_Title1:Hide()
			SuperTooltip_StaticPart_Title2:Hide()
			SuperTooltip_StaticPart_Animate:Hide()
		end
		if nZhiZunAddPer > 0 and nZhiZunAddPer < 60 then
			SuperTooltip_StaticPart_ZhiZun:SetText(string.format("#HThång linh ðµ: #cfff263%d/9#H(+%d%%)",tonumber(nZhiZunLevel),nZhiZunAddPer));
		elseif nZhiZunAddPer >= 60 then
			SuperTooltip_StaticPart_ZhiZun:SetText("#HThiên ðÕo: (+60%)");
		end
		--Long Vån bi¬u hi®n
		if( szPropertys ~= nil) then 
			if typeDesc == "#cffcc99Long Vån" or typeDesc == "#cffcc99Long vån" then
				SuperTooltip_StaticPart_Item2:SetText("#cC8B88EÐµ B«n: 200/200");
				SuperTooltip_StaticPart_Item3:SetText("#cC8B88ES¯ l¥n có th¬ sØa: 3/3");
			end
		end	
		--tu luyï¿½n biï¿½u hiï¿½n
		local nXiuLian,MIJI_code = SuperTooltips:GetItemXiuLian()
		if nXiuLian == 1 then
			SuperTooltip_StaticPart_Item1:SetText("#{XL_XML_29}");
			SuperTooltip_StaticPart_Item3:Hide()
			typeDesc = ""
			SuperTooltip_Explain:SetText(szExplain);
			SuperTooltip_ShortDesc:Hide()
			return 1;
		end
		if nXiuLian == 2 then
			if MIJI_code < 12 then
				local MIJI_StrCode = {}
				local MIJI_Add = DataPool:GetXiuLianMiJiInfo(MIJI_code,3)
				local MIJI_Add_Next = DataPool:GetXiuLianMiJiInfo(MIJI_code,4)
				local MIJI_Add_Fina = GetXiuLianMiJiInfoEx(MIJI_code)
				local MIJI_Name = {"Lñc lßþng","Nµi Lñc","Th¬ lñc","Ð¸nh lñc","Thân pháp","NgoÕi công công kích","Nµi công công kích","NgoÕi công phòng ngñ","Nµi công phòng ngñ","Chính xác","Thi¬m T¸"}
				MIJI_StrCode[1] = "#WC½ bän "..MIJI_Name[MIJI_code].." tång lên: #H"..MIJI_Add.."%"
				MIJI_StrCode[2] = "#WC½ bän "..MIJI_Name[MIJI_code].." tång lên: #H"..MIJI_Add_Fina.."%"
				MIJI_StrCode[3] = "#WC½ bän "..MIJI_Name[MIJI_code].." tång lên: #H"..MIJI_Add_Next.."%"
				szExplain = "#WHi®u quä c¤p hi®n tÕi: \n"..MIJI_StrCode[1].."\n \n".."#WHi®u quä sau khi ch¸u änh hß·ng cüa tâm pháp và c¤p nhân v§t:".."\n"..MIJI_StrCode[2].."\n \n".."#WHi®u quä c¤p tiªp theo: \n"..MIJI_StrCode[3].."\n \n".."#W"..szExplain
			end
			local nMiJi_JingJie,nMijiLevel,nMijiLevelMax,nNeedMoney,nNeedExp = DataPool:GetXiuLianMiJiInfo(MIJI_code,1)
			SuperTooltip_StaticPart_Item1:SetText(string.format("#cfff263C¤p: %d/%d",nMijiLevel,nMijiLevelMax));
			SuperTooltip_StaticPart_Item2:SetText(string.format("#cfff263Cänh gi¾i: %d",nMiJi_JingJie));
			SuperTooltip_StaticPart_Item3:Hide()
			SuperTooltip_Explain:SetText(szExplain);
			SuperTooltip_ShortDesc:Hide()
			return 1;
		end
			--*************************************************chï¿½n nguyï¿½n hï¿½ thï¿½ng *************************************************
		if( szExplain ~= nil ) then 
			local ZYPos1,ZYPos2 = string.find(ItemTitle, "Chân [Nn]guyên *%-")
			local ZYPos3,ZYPos4 = string.find(ItemTitle, "H°n [Nn]guyên *%-")
			if (ZYPos1 ~= nil and ZYPos2 ~= nil) or (ZYPos3 ~= nil and ZYPos4 ~= nil) then
				local nameColor = ""
				local nZhenYuanData = tonumber(string.sub(typeDesc,9,16))
				if nZhenYuanData ~= nil and nZhenYuanData >= 38000000 then
					local Index = nZhenYuanData-38000000 
					local nZhenYuanType = DataPool:GetPneumaProperty( Index, 3 )
					local nLevel_ZhenYuan = DataPool:GetPneumaProperty( Index, 4 )
					local strXiaoGuo = DataPool:GetPneumaProperty( Index, 8 )
					if nLevel_ZhenYuan < 9 then
						szPropertys = strXiaoGuo.."#r#cffcc99C¤p tiªp theo#r#W" ..DataPool:GetPneumaProperty( Index+1, 8 )
					else
						szPropertys = strXiaoGuo.."#r#cffcc99C¤p tiªp theo: #r#WChân nguyên hi®n tÕi ðã ðÕt c¤p cao nh¤t."
					end
					local nLevel_ZhenYuan_Color = DataPool:GetPneumaProperty(Index,2)
					ItemTitle = Lua_GetPneumaColor(nLevel_ZhenYuan_Color)..ItemTitle
					SuperTooltip_Property:SetText(szPropertys);
					SuperTooltip_Explain:SetText(szExplain);
					return 1;
				end
			end
		end
		---hï¿½o hiï¿½p ï¿½n  
		if szPropertys ~= nil then
			local sPos1, ePos1 = string.find(szPropertys, "#XY=")
			if sPos1 ~=nil and ePos1 ~= nil then
				local nHXYId = string.sub(szPropertys,ePos1+1,ePos1+8)
				nHXYId = tonumber(nHXYId)
				--trï¿½m Binh tinh thï¿½ng
				if nEquipMasterFlag == 1 then
					SuperTooltip_BaiBingJingTong_Text:SetText(string.format("#c00ccffC¤p trang b¸ giäm xu¯ng %s ( Bách Binh Tinh Thông ) ",75))
				end
				SuperTooltip_StaticPart_Title:SetText("#cFF0000"..SuperTooltips:GetTitle());
				local nHXYShowData,nGrowLevel,nJudgeMsg,nIsKM,nDWPropertys = "",0,nil,0,""
				if g_NewAuthorInfo ~= 0 then
				--	szAuthor = DataPool:GetJunXieSuperTooltip()
				end
				
				nHXYShowData,nGrowLevel = Lua_GetHXYShowInBags(szAuthor,nHXYId)
				
				local tmp1 = string.find(szPropertys, "khóa #r")
				local tmp3 = string.find(szPropertys, "tÕc kh¡c #r")	
				if tmp3~=nil then
					szPropertys = string.gsub(szPropertys, "tÕc kh¡c #r", "tÕc kh¡c #r"..string.format(nDWPropertys.."#GC¤p trß·ng thành: %d\n",nGrowLevel));
				elseif tmp1~=nil then
					szPropertys = string.gsub(szPropertys, "khóa #r", "khóa #r"..string.format(nDWPropertys.."#GC¤p trß·ng thành: %d\n",nGrowLevel));
				end	
				for i = 1,9 do
					g_Stars[i]:Hide();
				end;
				szPropertys = string.gsub(szPropertys,"#XY="..tostring(nHXYId),nHXYShowData)
				szPropertys = string.gsub(szPropertys, "Nh£t ðßþc s¨ khóa", "Ðã khóa");
				if nJudgeMsg ~= nil and nJudgeMsg ~= "" then
					szPropertys = string.gsub(szPropertys, "#P Tß ch¤t chßa giám ð¸nh", nJudgeMsg);
				end
				--kh¡c minh
				if nIsKM ~= nil and nIsKM == 1 then
					local nKMpos = string.find(szPropertys, "khóa #r")
					if nKMpos ~= nil then
						szPropertys = string.gsub(szPropertys, "khóa #r", "khóa #r#{GMItem_Equip_6}");
					end
				end
			end
		end
		if typeDesc ~= nil and szPropertys ~= nil then
			local Pos1_LP,Pos2_LP = string.find(typeDesc, "LP_")
			if Pos1_LP ~= nil and Pos2_LP ~= nil then
				LP_Data = Split(typeDesc,"_")
				local LP_Level = tonumber(LP_Data[2])
				if LP_Level == nil then
					LP_Level = 1
				end
				SuperTooltip_StaticPart_Item2:SetText("#cC8B88EÐµ B«n: 200/200");
				SuperTooltip_StaticPart_Item3:SetText("#cC8B88ES¯ l¥n có th¬ sØa: 3/3");
				SuperTooltip_ShortDesc_Text:SetText("#cC8B88EBang Hµi Linh Bài");
	
				local ShowLPMsg,nStarNum_LP = Lua_GetLingPaiPropertys(szAuthor,LP_Level)
				local sPos1, ePos1 = string.find(szPropertys, "# LP=")
				if sPos1 ~=nil and ePos1 ~= nil then
					local str = string.sub(szPropertys,ePos1+1,ePos1+8)
					szPropertys= string.gsub(szPropertys,"# LP="..str,""..ShowLPMsg)
				end
				SuperTooltip_ShowStar(nStarNum_LP)
	

			end
		end
		--===========================Linh Bài Bäo Châu
		local LS_Pos1,LS_Pos2 = string.find(ItemTitle, "Bäo Châu%-") -------????????????
		if  LS_Pos1 ~= nil and LS_Pos2 ~= nil and typeDesc ~= nil and nLPGemMsg[string.sub(typeDesc,-1)] ~= nil then
			if szPropertys == nil then szPropertys = "" end -- 05/12/2026: vat pham xem truoc khong co thuoc tinh
			if szAuthor ~= nil then
				local starpos1,endpos1,nLSLevel = string.find(szAuthor,"&RS(%w%w)")
				if starpos1 ~= nil and  endpos1 ~= nil then
					szPropertys = szPropertys.."#c009933C¤p trß·ng thành: "..tonumber(nLSLevel).."\n"
					local LS_Sign = string.sub(typeDesc,string.len(typeDesc),string.len(typeDesc))
					local nFinalAdd_LS = nLPGemMsg[LS_Sign][3]
					for i = 1,tonumber(nLSLevel)-1 do
						nFinalAdd_LS = nFinalAdd_LS + nLPGemMsg[LS_Sign][4]
					end
					szPropertys = szPropertys.."#cfabf8fLinh Bài ðßþc khäm: "..nLPGemMsg[LS_Sign][2]..nFinalAdd_LS.."\n"
					szPropertys = szPropertys
					SuperTooltip_Property:SetText(szPropertys);
				end
			else
				szPropertys = szPropertys.."#c009933C¤p trß·ng thành: 1".."\n"
				local LS_Sign = string.sub(typeDesc,string.len(typeDesc),string.len(typeDesc))
				szPropertys = szPropertys.."#cfabf8fLinh Bài ðßþc khäm: "..nLPGemMsg[LS_Sign][2]..nLPGemMsg[LS_Sign][3].."\n"
				szPropertys = szPropertys
				SuperTooltip_Property:SetText(szPropertys);
				--trñc tiªp cam ch¸u mµt b§c
			end
			SuperTooltip_ShortDesc_Text:SetText("#cC8B88ETÑ Tßþng Bäo Châu");
			SuperTooltip_Explain:SetText(szExplain);
			return 1;
		end
		
		
		--Newthï¿½n khï¿½ thuï¿½c tï¿½nh thu hoï¿½ch
		if szPropertys ~= nil then
			local sPos1, ePos1 = string.find(szPropertys, "#SQ=")
			if sPos1 ~= nil and ePos1 ~= nil then
				local nSuperChar = string.sub(szPropertys,ePos1+1,ePos1+8)
				local nWeaponAttr = Lua_GetSuperWeaponSX(szAuthor)
				szPropertys= string.gsub(szPropertys,"#SQ="..nSuperChar,""..nWeaponAttr)
			end
		end
		if typeDesc ~= nil and szPropertys ~= nil and (string.find(SuperTooltips:GetTitle(),"Trùng [Ll]âu") or string.find(SuperTooltips:GetTitle(),"Tr÷ng [Ll]âu")) ~= nil then
			if string.find(typeDesc,"Gi¾i Chï") ~= nil 
			or string.find(typeDesc,"HÕng Liên") ~= nil 
			or string.find(typeDesc,"Hµ Phù") ~= nil then
				if string.find(SuperTooltips:GetTitle(),"^Chân *%-? *Tr") == nil then
					if string.find(szPropertys,"(2/3)") ~= nil then
						szPropertys = string.gsub(szPropertys,"{equip_attr_restorehp}%s%p1","Mi­n d¸ch kh¯ng chª tÖ l®  +5%%")
					elseif string.find(szPropertys,"(3/3)") ~= nil then
						szPropertys = string.gsub(szPropertys,"{equip_attr_restorehp}%s%p1","Mi­n d¸ch kh¯ng chª tÖ l®  +5%%")
						szPropertys = string.gsub(szPropertys,"{equip_attr_restorehp}%s%p2","Mi­n d¸ch kh¯ng chª tÖ l®  +5%%")
					end			
					-- (VN) khong return o day, di xuong khoi dich chu Trung cuoi ham
					-- SuperTooltip_Explain:SetText(szExplain);
					-- return 1	
				end
			end		
		end
		
		if bShowExplainExtra == 1 then
		
			local m_Level = 1;
			local m_Lestl = 0;
			local m_nLevel = 0;
			local m_RuZhen = 0;
			local nQuan = 0;
			local szIcon = SuperTooltips:GetIconName()
			SuperTooltip_StaticPart_Item3:SetText("");
			if szAuthor ~= nil then
				local Pos3,Pos4,Level,nLest,nLevel,RuZhen,rnQuan = string.find(szAuthor,"&XS(%w)(%w%w)(%w)(%w)(%w)")
				m_Level = tonumber(Level)
				m_Lestl = tonumber(nLest)
				m_nLevel = tonumber(nLevel)
				if RuZhen ~= nil then
					m_RuZhen  = tonumber(RuZhen)
					nQuan  = tonumber(rnQuan)
				end
			end
			local szName = DataPool:LuaFnGetUnderArmourJewelName(Item, m_Lestl)
			local szDesc1,szDesc2,nData1,ArmorType,Quan = DataPool:LuaFnGetAmourszDesc1(Item,m_Level-1,nQuan)
			local szPropertys =  "#G"..m_Level.." Giai tinh thÕch: #r#W"..string.format(szDesc1,Armor_JunWenXin_GetPercentageString(nData1)).."%#r"
			local typeDesc = "#cffcc99c¯ h°n tinh thÕch"
			if ArmorType == 4 then
				typeDesc = "#cffcc99hµ th¬ tinh thÕch"
			end
			if m_Lestl > 0 then--and
				szIcon = DataPool:LuaFnGetUnderArmourJewelzIcon(Item, m_Lestl)
				SuperTooltip_StaticPart_Item3:SetText("#cC8B88EDi®u giai: "..m_nLevel.." Giai" );
				szPropertys = szPropertys.."#G"..m_nLevel.." Giai di®u thÕch: #r#W"..DataPool_LuaFnGetUnderArmourPlateEffectDesc(m_Lestl, m_nLevel)
			end
			SuperTooltip_StaticPart_Title:SetText(szName);
			SuperTooltip_StaticPart_Icon:SetImage(szIcon);
			SuperTooltip_StaticPart_Item1:SetText("#cC8B88ETinh giai: "..m_Level.." Giai");
			SuperTooltip_StaticPart_Item2:SetText("");
			SuperTooltip_ShortDesc_Text:SetText(typeDesc);

			SuperTooltip_Armor:SetText( "#GC¯ h°n tinh thÕch cùng hi®u quä loÕi hình tinh thÕch chï có th¬ vào tr§n 1 khöa; Hµ th¬ tinh thÕch chï có th¬ vào tr§n 1 khöa." )
			if m_RuZhen == 0 then
				SuperTooltip_Explain:SetText("#c00ccffTinh tr§n tinh c¤p tång thêm#r#GTinh tr§n tinh c¤p #WðÕt #G3#W, #G6#W, #G9#W sao s¨ tång thêm hi®u quä cho #YTinh thÕch#W.");
			end
			if m_RuZhen == 1 and nQuan > 0 then
				nData1 = nData1+Quan
				SuperTooltip_Explain:SetText("#c00ccffTinh tr§n tinh c¤p tång thêm#r#G"..nQuan.."#W sao tång thêm: #r"..string.format(szDesc2,Armor_JunWenXin_GetPercentageString(nData1)).."%");
			end
			SuperTooltip_Property:SetText(szPropertys);
			return 1
		end
		
		szPropertys = szPropertys or ""; szPropertys = string.gsub(szPropertys, "#c009933#([^#{\n]-%(%d+¼¶%))", "#c009933%1"); szPropertys = string.gsub(szPropertys, "%((%d+)¼¶%) %+(%d+)%(¹²(%d+)£¬ÒÑ½â·â(%d+)%%%)", " (C¤p %1) +%2 (T±ng %3, ðã giäi ¤n %4%%)"); szPropertys = string.gsub(szPropertys, "%((%d+)¼¶%)", " (C¤p %1)");
		szPropertys = string.gsub(szPropertys, "°µÆ÷Á¬»÷¼¼ÄÜ", "Ám khí KÛ nång Liên Kích");
		szPropertys = szPropertys or "";
		szPropertys = string.gsub(szPropertys, "Éý¼¶ËùÐè", "Yêu c¥u nâng c¤p"); szPropertys = string.gsub(szPropertys, "´ËµñÎÆÒÑ´ïµ½Âú¼¶¡£", "Ðiêu Vån ðã ðÕt c¤p t¯i ða.");
		szPropertys = string.gsub(szPropertys, "µÄÐþ¹¥»÷", " Huy«n công");
		szPropertys = string.gsub(szPropertys, "µÄ»ð¹¥»÷", " Höa công");
		szPropertys = string.gsub(szPropertys, "µÄ¶¾¹¥»÷", " Ðµc công");
		szPropertys = string.gsub(szPropertys, "µÄ±ù¹¥»÷", " Bång công");
		szPropertys = string.gsub(szPropertys, "µÄ´©´Ì¹¥»÷", "T¤n công xuyên th¤u");
		szPropertys = string.gsub(szPropertys, "ÑªÉÏÏÞ", "Gi¾i hÕn sinh lñc");
		szPropertys = string.gsub(szPropertys, "±ù¹¥»÷", "Bång công");
		szPropertys = string.gsub(szPropertys, "»ð¹¥»÷", "Höa công");
		szPropertys = string.gsub(szPropertys, "Ðþ¹¥»÷", "Huy«n công");
		szPropertys = string.gsub(szPropertys, "¶¾¹¥»÷", "Ðµc công");
		szPropertys = string.gsub(szPropertys, "ÃüÖÐ", "Chính xác");
		szPropertys = string.gsub(szPropertys, "ÉÐÎ´´ã¶¾", "Chßa t¦m ðµc");
		szPropertys = string.gsub(szPropertys, "Ë«¼«", "Song Cñc");
		szPropertys = string.gsub(szPropertys, "¹²", "T±ng ");
		szPropertys = string.gsub(szPropertys, "ÒÑ½â·â", "Ðã giäi ¤n "); szPropertys = string.gsub(szPropertys, "ÉúÐ§", "hi®u lñc "); 

		
		szPropertys = string.gsub(szPropertys, "Ôö¼Ó", " tång ");
		szPropertys = string.gsub(szPropertys, "²ÔäéÒ»Ê½", "Thß½ng Minh Nh¤t ThÑc");
		szPropertys = string.gsub(szPropertys, "²Ôäé¶þÊ½", "Thß½ng Minh Nh¸ ThÑc");
		szPropertys = string.gsub(szPropertys, "²ÔäéÈýÊ½", "Thß½ng Minh Tam ThÑc");
		szPropertys = string.gsub(szPropertys, "²ÔäéËÄÊ½", "Thß½ng Minh TÑ ThÑc");
		szPropertys = string.gsub(szPropertys, "²ÔäéÎåÊ½", "Thß½ng Minh Ngû ThÑc");
		
		szPropertys = string.gsub(szPropertys, "(%d+)¼¶", " C¤p %1");










		szPropertys = string.gsub(szPropertys, "%s*£¨%s*", " (");
		szPropertys = string.gsub(szPropertys, "%s*£©", ")");
		szPropertys = string.gsub(szPropertys, "%s*£º%s*", ": ");
		szPropertys = string.gsub(szPropertys, "¡¤Ú¤Ê¯", "");
        szPropertys = string.gsub(szPropertys, "¡¤¾§Ê¯", "");
        szPropertys = string.gsub(szPropertys, "¡¤", " - ");
		szPropertys = string.gsub(szPropertys, "£¬%s*", ", ");
		szPropertys = string.gsub(szPropertys, "Íâ¹¦¹¥»÷", "NgoÕi công "); szPropertys = string.gsub(szPropertys, "ÄÚ¹¦¹¥»÷", "Nµi công "); szPropertys = string.gsub(szPropertys, "Íâ¹¦·ÀÓù", "NgoÕi thü "); szPropertys = string.gsub(szPropertys, "ÄÚ¹¦·ÀÓù", "Nµi thü "); szPropertys = string.gsub(szPropertys, "ÆøÉÏÏÞ", "Gi¾i hÕn khí "); szPropertys = string.gsub(szPropertys, "ËùÓÐÊôÐÔ", "T¤t cä thuµc tính "); szPropertys = string.gsub(szPropertys, "Íâ¹¥¹¥»÷", "NgoÕi công ");
		szPropertys = string.gsub(szPropertys, "ÄÚ¹¥¹¥»÷", "Nµi công ");
		szPropertys = string.gsub(szPropertys, "Íâ¹¥·ÀÓù", "NgoÕi thü ");
		szPropertys = string.gsub(szPropertys, "ÄÚ¹¥·ÀÓù", "Nµi thü ");
		szPropertys = string.gsub(szPropertys, "»áÐÄ¹¥»÷", "Chí mÕng ");
		szPropertys = string.gsub(szPropertys, "»áÐÄ·ÀÓù", "Kháng chí mÕng "); szPropertys = string.gsub(szPropertys, "»áÐÄ", "Chí mÕng "); 
		szPropertys = string.gsub(szPropertys, "Á¦Á¿", "Cß¶ng lñc ");
		szPropertys = string.gsub(szPropertys, "ÌåÁ¦", "Th¬ lñc ");
		szPropertys = string.gsub(szPropertys, "Éí·¨", "Thân pháp ");
		szPropertys = string.gsub(szPropertys, "ÁéÆø", "Nµi lñc ");
		szPropertys = string.gsub(szPropertys, "¶¨Á¦", "Trí lñc ");
		szPropertys = string.gsub(szPropertys, "ÉÁ±Ü", "Né tránh ");
		szPropertys = string.gsub(szPropertys, "Íâ¹¥", "NgoÕi công ");
		szPropertys = string.gsub(szPropertys, "ÄÚ¹¥", "Nµi công ");
		szPropertys = string.gsub(szPropertys, "Á¬»÷", "Liên kích ");
		szPropertys = string.gsub(szPropertys, "¼¼ÄÜ", "KÛ nång ");
		szPropertys = string.gsub(szPropertys, "ÉËº¦", "Sát thß½ng ");
		szPropertys = string.gsub(szPropertys, "¹¥»÷", "Công kích ");
		szPropertys = string.gsub(szPropertys, "·ÀÓù", "Phòng ngñ ");
		szPropertys = string.gsub(szPropertys, "Ð§¹û", "Hi®u quä ");
		szPropertys = string.gsub(szPropertys, "ÀäÈ´", "H°i phøc ");
		szPropertys = string.gsub(szPropertys, "Ê±¼ä", "Th¶i gian ");
		szPropertys = string.gsub(szPropertys, "µÈ¼¶", "C¤p b§c ");
		szPropertys = string.gsub(szPropertys, "Ä¿±ê", "Møc tiêu ");
		szPropertys = string.gsub(szPropertys, "Ôì³É", "Gây ra ");
		szPropertys = string.gsub(szPropertys, "±¬»÷", "BÕo kích ");
		szPropertys = string.gsub(szPropertys, "Å­Æø", "Nµ khí ");
		szPropertys = string.gsub(szPropertys, "ÆøÑª", "Khí huyªt ");
		szPropertys = string.gsub(szPropertys, "ÊôÐÔ", "Thuµc tính ");
		szPropertys = string.gsub(szPropertys, "Ãë", " giây"); szPropertys = string.gsub(szPropertys, "(%S)  +", "%1 ");

		if( szPropertys ~= nil) then
			SuperTooltip_Property:SetText(szPropertys);
		end
		SuperTooltip_Explain:SetText(szExplain);
		AxTrace( 8,0,"Show tooltip  "..szExplain);
		return 1;
		
end

--vï¿½ ï¿½ï¿½o biï¿½u hiï¿½n
function SuperTooltip_ShowSectTalent()
	local isValid,Level,desc1,nLestTseid,szLevelDes = SuperTooltips:GetSectTalentShowData();
	if isValid == nil then
		PushDebugMessage("SuperTooltip_ShowSectTalent typeDesc == nil")
		return 0
	end
	--biï¿½u hiï¿½n trï¿½ng thï¿½i tï¿½nh ï¿½u
	local toDisplay = "";
	if(SuperTooltips:GetTitle()~="" and SuperTooltips:GetIconName()~="")then
		toDisplay = toDisplay .."SuperTooltip_PageHeader";
	end
	local nDATE = Split(szLevelDes,";")
	local nTab = table.getn(nDATE) 
	local szExplain = ""
	if nTab == 2 then
		szExplain = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]))
	elseif nTab == 3 then
		szExplain = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]),tonumber(nDATE[3]))
	else
		szExplain = string.format(nLestTseid,tonumber(nDATE[1]))
	end
	if string.len(szExplain) > 1 then
		toDisplay = toDisplay .. ";SuperTooltip_Explain";
	end
	--biï¿½u hiï¿½n lï¿½p rï¿½p nï¿½i dung
	if(toDisplay=="") then
		this:Hide();
		return 0
	end
	
	_SuperTooltip_:SetProperty("PageElements",  toDisplay);
	
	--tiï¿½u ï¿½ tin tï¿½c
	SuperTooltip_StaticPart_Title:SetText("#cFF9900"..SuperTooltips:GetTitle());
	--ï¿½ tiï¿½u tin tï¿½c biï¿½u hiï¿½n
	SuperTooltip_StaticPart_Icon:SetImage(SuperTooltips:GetIconName());
	if Level == 0 then--and
		SuperTooltip_Property:SetText("C¤p 1 hi®u quä (kích hoÕt có hi®u lñc) #r");
	end

		    szExplain = string.gsub(szExplain, "£º", " :");
        desc1 = string.gsub(desc1, "£º", " :");
		    szExplain = string.gsub(szExplain, "µ±Ç°µÈ¼¶", "C¤p hi®n tÕi");
        desc1 = string.gsub(desc1, "µ±Ç°µÈ¼¶", "C¤p hi®n tÕi");
	SuperTooltip_Explain:SetText(szExplain);

	
	SuperTooltip_StaticPart_Item1:SetText("");
	SuperTooltip_StaticPart_Item2:SetText(desc1);
	
	return 1
end
function Armor_JunWenXin_GetPercentageString(num)
	if tonumber(num) == nil then
		return ""
	end
	
	local intPart = math.floor(num / 100)
	local floatPart = math.floor(math.mod(num, 100) / 10)
	
	if floatPart == 0 then
		return intPart
	else
		return intPart.."."..floatPart
	end
end
function DataPool_LuaFnGetUnderArmourPlateEffectDesc(iPlate,iPlateLevel)
	local retStr = ""
	local JewelPlateEffectDesc = {
	[1]={{10,15,20},{100,150,200},"Ðã b¸ hi¬u ý thß½ng t±n sau, có #G%s#WtÖ l® gia tång tñ thân Hµi thü #G%s#W, Liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	[2]={{5,8,10},{5,8,10},"Thi¬m T¸ thành công sau, có #G%s#WtÖ l® gia tång #G%s#Wmi­n thß½ng dçn, liên tøc #G5#Wgiây, th¶i gian phøc h°i #G20#Wgiây."},
	
	[3]={{1.2,1.8,2.5},{6,8,10},"Ðã b¸ thß½ng t±n sau, có #G%s#WtÖ l® gây ra m²i giây h°i phøc tñ thân Huyªt Thßþng HÕn #G2%%#Wsinh m®nh giá tr¸ hi®u quä, liên tøc #G%s#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	[4]={{10,15,20},{12,18,25},"Ðã b¸ tän công, Phong Huy®t, Th¤t Minh, Tê Li®t, phong ¤n, ngÕnh thÆng, thÑ tám bän tâm pháp kÛ nång kh¯ng chª khi, có #G%s#WtÖ l® gia tång #G%s#Wmi­n thß½ng dçn, liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	
	[5]={{10,15,20},{5,8,10},"Ðã b¸ hi¬u ý thß½ng t±n sau, có #G%s#WtÖ l® nh§n ðßþc mµt cái tñ thân Huyªt Thßþng HÕn #G%s#Whµ thuçn, hµ thuçn khä h¤p thu ðã b¸ thß½ng t±n #G100%%#W, Liên tøc #G10#Wgiây, th¶i gian phøc h°i #G60#Wgiây."},
	
	
	[6]={{15,20,30},{150,200,300},"Ðß½ng #G2#Wgiây nµi ðiªu huyªt l¾n h½n #G30%%#W, L§p tÑc h°i phøc Huyªt Thßþng HÕn #G%s#Wsinh m®nh giá tr¸, th¶i gian phøc h°i #G30#Wgiây."},
	[7]={{50,75,100},{500,750,1000},"M²i t±n th¤t #G1%%#Wsinh m®nh giá tr¸, Hµi thü gia tång #G2%%#W, Nhi«u nh¤t gia tång #G%s#WHµi thü."},
	}
	iPlate = tonumber(iPlate)
	iPlateLevel = tonumber(iPlateLevel)
	if iPlate <1 or  iPlateLevel <1 then
		return retStr
	end
	if iPlateLevel >3 then iPlateLevel=3 end
	local a = JewelPlateEffectDesc[iPlate]
	if a then
		local a1 = a[1][iPlateLevel].."%"
		local a2 = a[2][iPlateLevel].."%"
		if iPlate==3 then 
		    a2 = a[2][iPlateLevel] 
		end
		retStr = string.format(a[3],a1,a2)
		if retStr~=nil then
			return retStr
		end
	end
	return retStr
end
--*******************************
--thu hoï¿½ch trang bï¿½ kï¿½ lï¿½i thï¿½m thï¿½nh [Client]
--*******************************
function Lua_GetBagZZItemExtAttr(szPropertys,nIndex,Level)
	if szPropertys == nil or szPropertys == "" then
	    return
	end
	local EffectTableName = {}
	local EffectTableValue = {}
	for i = 1,table.getn(EquipAttrDataTab) do
	    local Pos1,Pos2,EquipAttr = string.find(szPropertys,EquipAttrDataTab[i][1].."%s%p(%d+)".."\n")  
		if EquipAttr ~= nil then
			table.insert(EffectTableName,"#"..EquipAttrDataTab[i][1])
			table.insert(EffectTableValue,tonumber(EquipAttr))
		end
	end
	return EffectTableName[nIndex],EffectTableValue[nIndex],tonumber(math.ceil(EffectTableValue[nIndex] * (Level/100)))
end
function Lua_GetBagZZItemExtAttrCount(szPropertys)
    if szPropertys == nil or szPropertys == "" then
	    return
	end
	local Num = 0
	for i = 1,table.getn(EquipAttrDataTab) do
	    local Pos1,Pos2,EquipAttr = string.find(szPropertys,EquipAttrDataTab[i][1].."%s%p(%d+)".."\n")  
		if EquipAttr ~= nil then
			Num = Num + 1
		end
	end
	return Num
end
--biï¿½u hiï¿½n chï¿½ ï¿½nh sï¿½ lï¿½ï¿½ng sao
function SuperTooltip_ShowStar(starNum)
	for i=1,starNum do
		if starNum <=4 then
			g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
		else
			g_Stars[i]:SetProperty("Animate", "Animate_Star");
		end
		g_Stars[i]:Show();
	end;
	for i=starNum+1, 9 do
		g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
		g_Stars[i]:Show();
	end
end

function Lua_GetSuperWeaponSX(nCreator)
	local nWeaponAttr = ""
	if nCreator ~= nil then
		local nSkillName = {"Bång","Höa","Huy«n","Ðµc"}
		local nSkillName_Add_A = {500,600,740,920,1140,1410,1730,2100,2520,3000}
		local nSkillName_Add_B = {8,12,16,21,26,32,38,45,52,60} 
		local Pos3,Pos4,nType_1,nLevel_1,nType_2,nLevel_2,nType_3,nLevel_3 = string.find(nCreator,"&ZX(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)")
		if Pos3 ~= nil and Pos4 ~= nil then
			nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_177}#r"
			if tonumber(nLevel_1) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_171}#r"
			elseif tonumber(nLevel_1) > 0 and tonumber(nType_1) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_172}#r"
			else
				nWeaponAttr = nWeaponAttr.."#c009933M®nh H°n V¸ (c¤p "..tonumber(nLevel_1).."): sát thß½ng "..nSkillName[tonumber(nType_1)].." công tång "..nSkillName_Add_A[tonumber(nLevel_1)].." ði¬m#r"
			end
			if tonumber(nLevel_2) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_174}#r"
			elseif tonumber(nLevel_2) > 0 and tonumber(nType_2) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_172}#r"
			else
				nWeaponAttr = nWeaponAttr.."#c009933Ð¸a H°n V¸ (c¤p "..tonumber(nLevel_2).."): giäm kháng "..nSkillName[tonumber(nType_2)].." tång "..nSkillName_Add_B[tonumber(nLevel_2)].." ði¬m, kéo dài 5 giây#r"
			end
			if tonumber(nLevel_3) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_176}#r"
			elseif tonumber(nLevel_3) > 0 and tonumber(nType_3) == 0 then
				nWeaponAttr = nWeaponAttr.."#{JXSQ_170811_172}#r"
			else
				nWeaponAttr = nWeaponAttr.."#c009933Thiên H°n V¸ (c¤p "..tonumber(nLevel_3).."): giäm gi¾i hÕn kháng "..nSkillName[tonumber(nType_3)].." tång "..tonumber(nLevel_3).."%%, kéo dài 5 giây#r"
			end
		end
	end
	return nWeaponAttr
end

--bang hï¿½i Linh Bï¿½i biï¿½u hiï¿½n
function Lua_GetLingPaiPropertys(szAuthor,nGrade)
	if szAuthor == nil then
		szAuthor = ""
	end
	local nLPExAttr = {--????
		["A"]= {5070,5710,6350,6990,7630,8270,8910,9550,10190,"#c009933Huyªt Thßþng HÕn"},
		["B"]= {4196,4846,5496,6146,6796,7446,8096,8746,9396,"#c009933khí hÕn mÑc cao nh¤t"},
		["C"]= {18,22,26,20,24,28,32,36,40,"#c009933Bö qua møc tiêu kháng Bång"},
		["D"]= {18,22,26,20,24,28,32,36,40,"#c009933Bö qua møc tiêu kháng Hoä"},
		["E"]= {18,22,26,20,24,28,32,36,40,"#c009933Bö qua møc tiêu kháng Huy«n"},
		["F"]= {18,22,26,20,24,28,32,36,40,"#c009933Bö qua møc tiêu kháng Ðµc"},
		["G"]= {10,14,18,22,26,30,34,38,42,"#c009933t¤t cä thuµc tính"},
		["H"]= {2,3,4,5,6,8,10,11,12,"#c009933Hµi công"},
		["I"]= {2,3,4,5,6,7,8,9,10,"#c009933Hµi thü"},
		["J"]= {2,3,4,5,6,7,8,9,10,"#c009933T¤n công b¢ng NgoÕi công c½ bän"},
		["K"]= {2,3,4,5,6,7,8,9,10,"#c009933T¤n công b¢ng Nµi công c½ bän"},
		}
	local nFinadlData = ""
	local nStarNum = 0 --??
	local nNoGem = "#-57 #{BHZB_140521_149}" --?????
	local nNoJiHuo_Gem = {"#-58 #{BHZB_140521_146}","#-58 #{BHZB_140521_147}","#-58 #{BHZB_140521_148}"}
	local nExAttr_Null = {"#{BHZB_140521_152}","#{BHZB_140521_154}","#{BHZB_140521_156}"}
	local nExAttr_NoAct = {"#{BHZB_140521_151}","#{BHZB_140521_153}","#{BHZB_140521_155}"}
	local nLP_Pos1,nLP_Pos2,nStarNum_LP,nGemType_1,nGemData_1,nGemType_2,nGemData_2,nGemType_3,nGemData_3,nGemType_4,nGemData_4,nExAttr,nSkill = string.find(szAuthor,"&LP(%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w)(%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 ~= nil and nLP_Pos2 ~= nil then
		nStarNum = tonumber(nStarNum_LP) --????
		local nDefRsTable = {-2,-2,-2,-2} --???????
		for i = 1,nGrade do --????????
			nDefRsTable[i] = 0
		end
		local nLP_LS_Num = 0
		if nGemType_1 == "0" then
			if nDefRsTable[1] == 0 then
				nFinadlData = nFinadlData..nNoGem.."\n"
			end
		else
			local nFinalAdd = nLPGemMsg[nGemType_1][3]
			for i = 1,tonumber(nGemData_1)-1 do
				nFinalAdd = nFinalAdd + nLPGemMsg[nGemType_1][4]
			end
			nFinadlData = nFinadlData..nLPGemMsg[nGemType_1][1].." (C¤p "..tonumber(nGemData_1)..") "..nLPGemMsg[nGemType_1][2]..nFinalAdd.."\n"
			nDefRsTable[1] = nFinalAdd
			nLP_LS_Num = nLP_LS_Num + 1
		end
		--
		if nGemType_2 == "0" then
			if nDefRsTable[2] == -2 then
				nFinadlData = nFinadlData..nNoJiHuo_Gem[1].."\n"
			elseif nDefRsTable[2] == 0 then
				nFinadlData = nFinadlData..nNoGem.."\n"
			end
		else
			local nFinalAdd = nLPGemMsg[nGemType_2][3]
			for i = 1,tonumber(nGemData_2)-1 do
				nFinalAdd = nFinalAdd + nLPGemMsg[nGemType_2][4]
			end
			nFinadlData = nFinadlData..nLPGemMsg[nGemType_2][1].." (C¤p "..tonumber(nGemData_2)..") "..nLPGemMsg[nGemType_2][2]..nFinalAdd.."\n"
			nDefRsTable[2] = nFinalAdd
			nLP_LS_Num = nLP_LS_Num + 1
		end
		--
		if nGemType_3 == "0" then
			if nDefRsTable[3] == -2 then
				nFinadlData = nFinadlData..nNoJiHuo_Gem[2].."\n"
			elseif nDefRsTable[3] == 0 then
				nFinadlData = nFinadlData..nNoGem.."\n"
			end
		else
			local nFinalAdd = nLPGemMsg[nGemType_3][3]
			for i = 1,tonumber(nGemData_3)-1 do
				nFinalAdd = nFinalAdd + nLPGemMsg[nGemType_3][4]
			end
			nFinadlData = nFinadlData..nLPGemMsg[nGemType_3][1].." (C¤p "..tonumber(nGemData_3)..") "..nLPGemMsg[nGemType_3][2]..nFinalAdd.."\n"
			nDefRsTable[3] = nFinalAdd
			nLP_LS_Num = nLP_LS_Num + 1
		end
		--
		if nGemType_4 == "0" then
			if nDefRsTable[4] == -2 then
				nFinadlData = nFinadlData..nNoJiHuo_Gem[3].."\n"
			elseif nDefRsTable[4] == 0 then
				nFinadlData = nFinadlData..nNoGem.."\n"
			end
		else
			local nFinalAdd = nLPGemMsg[nGemType_4][3]
			for i = 1,tonumber(nGemData_4)-1 do
				nFinalAdd = nFinalAdd + nLPGemMsg[nGemType_4][4]
			end
			nFinadlData = nFinadlData..nLPGemMsg[nGemType_4][1].." (C¤p "..tonumber(nGemData_4)..") "..nLPGemMsg[nGemType_4][2]..nFinalAdd.."\n"
			nDefRsTable[4] = nFinalAdd
			nLP_LS_Num = nLP_LS_Num + 1
		end
		--
		--mï¿½ rï¿½ng thuï¿½c tï¿½nh biï¿½u hiï¿½n
		local nExAttrType,nExAttrData = {},{}
		local nExAttrNum = 0
		for i = 1,3 do
			nExAttrType[i] = string.sub(nExAttr, (i*2) - 1,(i*2) - 1);
			if nExAttrType[i] ~= "0" then
				nExAttrNum = nExAttrNum + 1
			end
			nExAttrData[i] = tonumber(string.sub(nExAttr, i*2,i*2));
		end
		nFinadlData = nFinadlData.."#ccc33ccm· rµng thuµc tính  ("..nExAttrNum.."/3)".."\n"
		for i = 2,4 do --?????????? nLP_LS_Num
			if nDefRsTable[i] > 0 then
				if nExAttrType[i - 1] ~= "0" then
					if nLP_LS_Num >= i then
						if nExAttrType[i - 1] == "J" or nExAttrType[i - 1] == "K" then
							nFinadlData = nFinadlData..nLPExAttr[nExAttrType[i - 1]][10].." +"..nLPExAttr[nExAttrType[i - 1]][tonumber(nExAttrData[i - 1])].."%%".."\n"
						else
							nFinadlData = nFinadlData..nLPExAttr[nExAttrType[i - 1]][10].." +"..nLPExAttr[nExAttrType[i - 1]][tonumber(nExAttrData[i - 1])].."\n"
						end
					else
						nFinadlData = nFinadlData..nExAttr_NoAct[i - 1].."\n"
					end
				else
					nFinadlData = nFinadlData..nExAttr_NoAct[i - 1].."\n"
				end
			elseif nDefRsTable[i] == 0 then --?????
				nFinadlData = nFinadlData..nExAttr_NoAct[i - 1].."\n"
			elseif nDefRsTable[i] == -2 then --?????
				nFinadlData = nFinadlData..nExAttr_Null[i - 1].."\n"
			end
		end
		--Linh Bï¿½i kï¿½ nï¿½ng biï¿½u hiï¿½n
		if nGrade >= 5 then
			nFinadlData = nFinadlData.."#{BHZB_140521_157}".."\n"
			if nSkill ~= "0" then
				local _,_,_, nBuffBaseString = Lua_GetRlBuffFromTable_Super(nSkill,nStarNum)
				nFinadlData = nFinadlData.."#c009933"..nBuffBaseString
			end
		else
			nFinadlData = nFinadlData.."#{BHZB_140521_157}".."\n".."#{BHZB_140521_161}"
		end
	else
		--cam chï¿½u trï¿½ng thï¿½i, khï¿½ng cï¿½ sï¿½ liï¿½u
		nFinadlData = nNoGem.."\n"
		for i = 1,3 do
			nFinadlData = nFinadlData..nNoJiHuo_Gem[i].."\n"
		end
		nFinadlData = nFinadlData.."#ccc33ccM· rµng thuµc tính  (0/3)".."\n"
		for i = 1,3 do
			nFinadlData = nFinadlData..nExAttr_Null[i].."\n"
		end
		nStarNum = 1
		nFinadlData = nFinadlData.."#{BHZB_140521_157}".."\n".."#{BHZB_140521_161}"
	end
	return nFinadlData,nStarNum
end
function Lua_GetHXYShowInBags(szAuthor,nHXYId)
	local nFinalData,nGrowLevel = "",0;
	local nHaveExMag = 0;
	if szAuthor ~= nil then
		local Pos1,Pos2 = string.find(szAuthor,"&XY")
		if Pos1 ~= nil and Pos2 ~= nil then
			nHaveExMag = 1;
		end
	end
	local nExAttrData = {18199,281,1775,592,166,31,51}
	local nExAttrType = {"#{equip_attr_maxhp} +%d","","#{equip_attr_hit} +%d","#{equip_attr_miss} +%d","#{equip_attr_con} +%d","#{equip_attr_all} +%d","#{equip_attr_all} +%d"}
	local nExAttrType_2 = {"#{equip_attr_attack_poison} +%d","#{equip_attr_attack_light} +%d","#{equip_attr_attack_fire} +%d","#{equip_attr_attack_cold} +%d"}
	local nExAttrType_3 = {"#{equip_attr_resistother_poison} +%d","#{equip_attr_resistother_light} +%d","#{equip_attr_resistother_fire} +%d","#{equip_attr_resistother_cold} +%d"}
	local nHXYType = Lua_GetBagItemHxyType(nHXYId);
	if nHXYType == nil or nHXYType < 1 or nHXYType > 4 then nHXYType = 1 end   -- ui-fixes-20261121: never index the tables with 0
	--Khï¿½ng biï¿½u hiï¿½n
		
	nFinalData = "#{HXYSJ_141031_23}\n"
	local nActiveLevel = {10,25,40,55,70,85,100}
	local nExEffect = ""
	if nHaveExMag == 0 then
		nGrowLevel = 1;
		--thø ¤n hi®u quä
		nExEffect = "#ccc33ccHào hi®p thø ¤n hi®u quä (0/7) \n"
		for i = 1,7 do
			nExEffect = nExEffect..string.format("#c605C4F(chßa kích hoÕt) hào hi®p ¤n ðÕt c¤p %d s¨ kích hoÕt",nActiveLevel[i]).."\n"
		end
	else
	
		local Pos1,Pos2,nLevel,nEffect_1,nEffect_2,nEffect_3,nEffect_4,nEffect_5,nEffect_6,nEffect_7 = string.find(szAuthor,"&XY(%w%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)(%w%w)")
		if Pos1 ~= nil and Pos2 ~= nil then
			nGrowLevel = tonumber(nLevel)
			local nActiveNum = 0;
			for i = 1,7 do
				if nGrowLevel >= nActiveLevel[i] then
					nActiveNum = i;
				end
			end
			nExEffect = string.format("#ccc33ccHào hi®p thø ¤n hi®u quä  (%d/7) \n",nActiveNum)
			local nEffectName = {"#GS· ch¸u tän công th¶i gian giäm b¾t %s giây","#GS· thø phong ¤n th¶i gian giäm b¾t %s giây","#GS· ch¸u Vi Kh¯n th¶i gian giäm b¾t %s giây","#GS· ch¸u Th¤t Minh th¶i gian giäm b¾t %s giây","#GS· ch¸u Tê Li®t th¶i gian giäm b¾t %s giây","#GS· thø phong huy®t th¶i gian giäm b¾t %s giây","#GS· ch¸u mê man th¶i gian giäm b¾t %s giây"}
			local nEffectTime = {nEffect_1,nEffect_2,nEffect_3,nEffect_4,nEffect_5,nEffect_6,nEffect_7}
			for i = 1,7 do
				if tonumber(nEffectTime[i]) ~= 0 then
					nEffectTime[i] = string.format(nEffectName[i],HXY_EffectTime[tonumber(nEffectTime[i])])
				else
					nEffectTime[i] = string.format("#c605C4F(chßa kích hoÕt) Hào hi®p ¤n ðÕt c¤p %d s¨ kích hoÕt",nActiveLevel[i])
				end
			end
			for i = 1,6 do
				nExEffect = nExEffect..nEffectTime[i].."\n";
			end
			nExEffect = nExEffect..nEffectTime[7]
		end
	end
	for i = 1,table.getn(nExAttrData) do
		if i == 2 then
			nFinalData = nFinalData..string.format(nExAttrType_2[nHXYType],math.ceil(nExAttrData[i] * (nGrowLevel/100))).."\n"
		elseif i == 7 then
			nFinalData = nFinalData..string.format(nExAttrType_3[nHXYType],math.ceil(nExAttrData[i] * (nGrowLevel/100))).."\n"
		else
			nFinalData = nFinalData..string.format(nExAttrType[i],math.ceil(nExAttrData[i] * (nGrowLevel/100))).."\n"
		end
	end
	return nFinalData..nExEffect,nGrowLevel
end

function Lua_GetHXYExAttrInfo(nHXYType,nGrowLevel,nIndex)
	local nExAttrData = {18199,281,1775,592,166,31,51}
	local nExAttrType = {"#{equip_attr_maxhp} +%d","","#{equip_attr_hit} +%d","#{equip_attr_miss} +%d","#{equip_attr_con} +%d","#{equip_attr_all} +%d","#{equip_attr_all} +%d"}
	local nExAttrType_2 = {"#{equip_attr_attack_poison} +%d","#{equip_attr_attack_light} +%d","#{equip_attr_attack_fire} +%d","#{equip_attr_attack_cold} +%d"}
	local nExAttrType_3 = {"#{equip_attr_resistother_poison} +%d","#{equip_attr_resistother_light} +%d","#{equip_attr_resistother_fire} +%d","#{equip_attr_resistother_cold} +%d"}
	local nFinalData = ""
	if nIndex == 2 then
		nFinalData = string.format(nExAttrType_2[nHXYType],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	elseif nIndex == 7 then
		nFinalData = string.format(nExAttrType_3[nHXYType],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	else
		nFinalData = string.format(nExAttrType[nIndex],math.ceil(nExAttrData[nIndex] * (nGrowLevel/100)))..""
	end
	return nFinalData
end

function Split(szFullString, szSeparator)
    local nFindStartIndex = 1
    local nSplitIndex = 1
    local nSplitArray = {}
    while true do
        local nFindLastIndex = string.find(szFullString, szSeparator, nFindStartIndex)
		if not nFindLastIndex then
			nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, string.len(szFullString))
			break
		end
		nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, nFindLastIndex - 1)
		nFindStartIndex = nFindLastIndex + string.len(szSeparator)
        nSplitIndex = nSplitIndex + 1
    end
    return nSplitArray
end

function SuperTooltip_OnHide()
	g_left = 0;
	g_top  = 0;
	g_right = 0;
	g_bottom = 0;
	g_mCmpWndCount = 0;
	-- SuperTooltips:CloseCmpWindowMain()
	-- SuperTooltips:CloseCmpWindowSub()
end
-------------------------------------------------------------------------------------------------------------------------------
--
-- thanh Khï¿½ng biï¿½u hiï¿½n vï¿½n bï¿½n
--
function SuperTooltip_ClearText()
		SuperTooltip_StaticPart_Title1:Hide()
        SuperTooltip_StaticPart_Title2:Hide()
		SuperTooltip_StaticPart_QL1:Hide()
		SuperTooltip_StaticPart_QL2:Hide()
		SuperTooltip_StaticPart_Animate:Hide()
		SuperTooltip_Notice:Hide()
		SuperTooltip_StaticPart_Title:SetText("");
		SuperTooltip_StaticPart_Item1:SetText("");
		SuperTooltip_StaticPart_Item2:SetText("");
		SuperTooltip_StaticPart_Item3:SetText("");
		SuperTooltip_StaticPart_Item4:SetText("");
		SuperTooltip_StaticPart_Item6:SetText("");

		SuperTooltip_Protect_Text:SetText("");
		SuperTooltip_StaticPart_DW:SetImage("")
		SuperTooltip_StaticPart_DW:Hide()
		SuperTooltip_StaticPart_DW1:SetImage("")
		SuperTooltip_StaticPart_DW1:Hide()
		g_FitTitle:Hide()	--	???
		g_FitTxt:Hide()		--	???
		g_Fit9Title:Hide()	--	???
		g_Fit9Txt:Hide()		--	???
		
		local starNum=9
		for i=1,starNum do
			g_Stars[i]:Hide();
		end;
		SuperTooltip_StaticPart_Gem1:SetImage("");
		SuperTooltip_StaticPart_Gem2:SetImage("");
		SuperTooltip_StaticPart_Gem3:SetImage("");
		SuperTooltip_StaticPart_Gem4:SetImage("");
		SuperTooltip_StaticPart_Gem1:Hide();
		SuperTooltip_StaticPart_Gem2:Hide()
		SuperTooltip_StaticPart_Gem3:Hide()
		SuperTooltip_StaticPart_Gem4:Hide()
		SuperTooltip_Explain:SetText("");
		SuperTooltip_Property:SetText("");
		SuperTooltip_Manufacturer:SetText("");
		SuperTooltip_StaticPart_Icon_Protected:Hide();
end

function SetupMoneyPart(type,nPrice)
	local StaticPart_GB_Ctl;
	local StaticPart_Money_Ctl;
		--sï¿½ dï¿½ng cï¿½i gï¿½ lï¿½m tiï¿½n
	local nUnit =  SuperTooltips:GetMoney1Type();
	if(type==1)then
		StaticPart_GB_Ctl = SuperTooltip_StaticPart_GB;
		local isShowJiaoZi = SuperTooltips:GetIsShowJiaoZi();
		if ( CU_MONEYJZ == nUnit ) then
			isShowJiaoZi = 1;
		end
		if (isShowJiaoZi == 1) then
			SuperTooltip_StaticPart_Money:Hide();
			StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money_JiaoZi;
		else
			SuperTooltip_StaticPart_Money_JiaoZi:Hide()
			StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money;
		end
	else
		StaticPart_GB_Ctl = SuperTooltip_StaticPart_GB_2;
		StaticPart_Money_Ctl = SuperTooltip_StaticPart_Money_2;
	end

	if(nUnit==nil)then
		nUnit = CU_MONEY;
	end;
	if(CU_MONEY	== nUnit or CU_TICKET == nUnit or CU_MONEYJZ == nUnit)       then      --?????, ??
			StaticPart_GB_Ctl:Hide()
			StaticPart_Money_Ctl:Show();
			StaticPart_Money_Ctl:SetProperty("MoneyNumber", tostring(nPrice));

	elseif(CU_GOODBAD == nUnit) then			--???
			
			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("Thi®n ác giá tr¸: " .. tostring(nPrice) .. " Ði¬m")


	elseif(CU_MORALPOINT == nUnit)  then	--???

			StaticPart_GB_Ctl:Show()
			SuperTooltip_StaticPart_Money:Hide();
			StaticPart_GB_Ctl:SetText("Sß ðÑc ði¬m: " .. tostring(nPrice) .. " Ði¬m")

	elseif(CU_BIND_YUANBAO == nUnit) then	--????

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("#{YBFQ_XML_1}" .. tostring(nPrice))
			
	elseif(CU_GIFTTOKEN == nUnit) then	--??

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("#{YBFQ_XML_1}" .. tostring(nPrice))

	elseif(CU_YUANBAO == nUnit) then	--??

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("Nguyên bäo: " .. tostring(nPrice))

	elseif(CU_ZENGDIAN == nUnit) then	--??

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			if g_YuanShopnIndex == 0 then
				StaticPart_GB_Ctl:SetText("T£ng ði¬m: " .. tostring(nPrice))
			elseif g_YuanShopnIndex == 1 then
				StaticPart_GB_Ctl:SetText("#{YBFQ_XML_1}" .. tostring(nPrice))
			elseif g_YuanShopnIndex == 2 then
				StaticPart_GB_Ctl:SetText("#{LJSD_120508_38}" .. tostring(nPrice))
			end

	elseif(CU_MENPAI_POINT == nUnit) then	--?????

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("Môn phái c¯ng hiªn ðµ: " .. tostring(nPrice))
	elseif(CU_LIJIN == nUnit) then	--??

			StaticPart_GB_Ctl:Show()
			StaticPart_Money_Ctl:Hide();
			StaticPart_GB_Ctl:SetText("#{LJSD_120508_38}" .. tostring(nPrice))
	end	
	
end;
function GetXiuLianMiJiInfoEx(nIndex,DataType)
	local nLowXinFaLevel = 150
	for i = 1,6 do
		local theAction = EnumAction(i-1, "xinfa");
		if Player:GetData("MENPAI") ~= 9 then --????
			local nXinfaId = LifeAbility : GetLifeAbility_Number(theAction:GetID());
			local nXinfa_level = Player:GetXinfaInfo(nXinfaId,"level");
			if nXinfa_level ~= nil and nLowXinFaLevel > nXinfa_level then
				nLowXinFaLevel = nXinfa_level
			end
		else
			nLowXinFaLevel = 0
		end
	end
	local nMijiAdd = DataPool:GetXiuLianMiJiInfo(nIndex,3)
	local FinalImpact = nMijiAdd * (Player:GetData("LEVEL")/100) * (nLowXinFaLevel/100)
	return tonumber(string.format("%.1f", FinalImpact))
end
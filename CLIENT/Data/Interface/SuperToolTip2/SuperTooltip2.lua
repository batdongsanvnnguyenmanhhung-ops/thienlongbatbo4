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

local g_PurpleColor = "#c9107e1";
local g_BlueColor   = "#c00ccff";
local g_YellowColor = "#cfeff95";
local g_GreenColor	= "#c5bc257";

local g_NeedClickHide = 0;
local g_FirstShow = 1;
local g_FitTitle;
local g_FitTxt;
local g_Fit9Title;
local g_Fit9Txt;
local g_StarsNum = 0;
--- m§t ngæ t½ vàng ð¯i Ñng m§t ngæ
local g_supertooltip2_sweet_words = {
    [1] = { sweetWords = "#{MYJS_120723_27}\n                     " }, 
    [2] = { sweetWords = "#{MYJS_120723_28}\n                     " }, 
    [3] = { sweetWords = "#{MYJS_120723_29}\n                     " }, 
    [4] = { sweetWords = "#{MYJS_120723_30}\n                     " }, 
    [5] = { sweetWords = "#{MYJS_120723_31}\n                     " }, 
    [6] = { sweetWords = "#{MGZL_121012_11}\n                     " }, 
    [7] = { sweetWords = "#{MGZL_121012_12}\n                     " }, 
    [8] = { sweetWords = "#{MGZL_121012_13}\n                     " }, 
    [9] = { sweetWords = "#{MGZL_121012_14}\n                     " }, 
    [10] = { sweetWords = "#{MGZL_121012_15}\n                     " }, 
    [11] = { sweetWords = "#{QRPHB_150113_172}\n                     " }, 
    [12] = { sweetWords = "#{QRPHB_150113_173}\n                     " },
	[13] = { sweetWords = "#{QXLS_150724_144}\n                     " }, 
    [14] = { sweetWords = "#{QXLS_150724_145}\n                     " }, 
	[15] = { sweetWords = "#{QRJJN_221118_201}\n                     " }, 
    [16] = { sweetWords = "#{QRJJN_221118_202}\n                     " }, 
}

local g_supertooltip2_space_num = {
    [1]  = { spaceStr = "             - "},
    [2]  = { spaceStr = "            - "},
    [3]  = { spaceStr = "           - "},
    [4]  = { spaceStr = "          - "},
    [5]  = { spaceStr = "         - "},
    [6]  = { spaceStr = "        - "},
    [7]  = { spaceStr = "       - "},
    [8]  = { spaceStr = "      - "},
    [9]  = { spaceStr = "     - "},
    [10] = { spaceStr = "    - "},
    [11] = { spaceStr = "   - "},
    [12] = { spaceStr = "  - "},
    [13] = { spaceStr = " - "},
    [14] = { spaceStr = "- "},
	[15] = { spaceStr = "- "},
	[16] = { spaceStr = "- "},
}
xSrtong = {
[0] = { Tooltip = "Hoan sÑc vû khí" },
[1] = { Tooltip = "Phiªn" },
[2] = { Tooltip = "Ð½n Ðoän" },
[3] = { Tooltip = "Song Ðoän" },
[4] = { Tooltip = "Ðao Búa" },
[5] = { Tooltip = "Thß½ng B±ng" },
[6] = { Tooltip = "Khuyên" },
[7] = { Tooltip = "Nõ loÕi" },
[8] = { Tooltip = "LoÕi Trß¶ng Trßþng" },
[9] = { Tooltip = "NULL" },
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
[22] = { Tooltip = "LoÕi Tiêu Kiªm" },
}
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

local nJingCuiType  = 0
local nJingCui = {0,0,0,0,0,0,0,0,0,0}
function SuperTooltip2_PreLoad()
	this:RegisterEvent("SHOW_SUPERTOOLTIP2", true);
	
		-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function SuperTooltip2_OnLoad()
	SuperTooltip2_StaticPart_Money:SetClippedByParent(0);
		g_Stars={
				SuperTooltip2_StaticPart_Star1,
				SuperTooltip2_StaticPart_Star2,
				SuperTooltip2_StaticPart_Star3,
				SuperTooltip2_StaticPart_Star4,
				SuperTooltip2_StaticPart_Star5,
				SuperTooltip2_StaticPart_Star6,
				SuperTooltip2_StaticPart_Star7,
				SuperTooltip2_StaticPart_Star8,
				SuperTooltip2_StaticPart_Star9,
		};
	for i=1,9 do
		g_Stars[i]:Hide();
	end;
	g_FitTitle = SuperTooltip2_StaticPart_QH1;
	g_FitTxt = SuperTooltip2_StaticPart_QH2;
	g_FitTitle:Hide();
	g_FitTxt:Hide();
	g_Fit9Title = SuperTooltip2_StaticPart_QL1;
	g_Fit9Txt = SuperTooltip2_StaticPart_QL2;
	g_Fit9Title:Hide();
	g_Fit9Txt:Hide();
	--AxTrace(0, 2, "LoadSuperTooltips");
end										

function SuperTooltip2_OnEvent(event)

--	SuperTooltip2_StaticPart_Money:Hide();
	if(event == "SHOW_SUPERTOOLTIP2") then
		if( arg0 == "1" and SuperTooltips2:IsPresent()) then
			
			SuperTooltips2:SendAskItemInfoMsg();
			SuperTooltip2_Update();
			_SuperTooltip2_:PositionSelf(0, 0, 1, 1);
			local rH = _SuperTooltip2_:GetProperty("AbsoluteHeight");
			_SuperTooltip2_:SetProperty("AbsoluteXPosition",0)
			_SuperTooltip2_:SetProperty("AbsoluteYPosition",0)
			SuperTooltip2_Frame:SetProperty("AbsoluteHeight", tostring(rH+5.0));

			if(g_FirstShow == 1) then 
				SuperTooltip2_Frame:CenterWindow();
				g_FirstShow = 0;
			end
			--------bi¬u hi®n trang b¸ có ði«u, so sánh cØa s± ---------Start
			-- local nCmpWndCount = tonumber(arg4)
			-- local posX = SuperTooltip2_Frame:GetProperty("AbsoluteXPosition")
			-- local posY = SuperTooltip2_Frame:GetProperty("AbsoluteYPosition")
			-- local nWidth = SuperTooltip2_Frame:GetProperty("AbsoluteWidth")
			-- SuperTooltips2:ShowCmp2WindowMain( tonumber(posX) ,tonumber(posY) ,tonumber(nWidth) ,nCmpWndCount )
			--------bi¬u hi®n trang b¸ có ði«u, so sánh cØa s± ---------End
			
			if IsWindowShow("DressSuperToolTip2") then
				CloseWindow("DressSuperToolTip2", true)
			end
			
			this:Show();			
			return;
        elseif arg0 == "3" and SuperTooltips2:IsPresent() and this:IsVisible() then
            --- loÕi tình hu¯ng này là: Nâng lên Altki®n, phäi ðóng cØa ðàm ðÕo kênh trang b¸ thuµc tính ð¯i l§p
            SuperTooltips2:ShowToolTips2WithAlt( 0 )
            return
		else
			this:Hide();
			return;
		end
	elseif( event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i m£t biên v¸ trí
		SuperTooltip2_Frame:CenterWindow();
		return ;
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		-- ð±i m¾i m£t biên v¸ trí	
		SuperTooltip2_Frame:CenterWindow();
		return ;
	end
	
	this:Hide();	
end

function SuperTooltip2_Update()
		g_NeedClickHide = 0;
		-- trß¾c thanh Không trß¾c kia bi¬u hi®n vån tñ
		SuperTooltip2_ClearText();
		
		if(SuperTooltips2:IsTransferItem()) then
			g_NeedClickHide = 1;
		end

		
		local typeDesc = SuperTooltips2:GetTypeDesc();
		local nGemHoleCounts = SuperTooltips2:GetGemHoleCounts();
		local nMoney1, szMoneyDesc1 = SuperTooltips2:GetMoney1();
		local nMoney2, szMoneyDesc2 = SuperTooltips2:GetMoney2();
		local szPropertys = SuperTooltips2:GetPropertys();
		szPropertys = TLBB_FixWuhunTooltip(szPropertys);
		szPropertys = TLBB_FixChongLouSet(szPropertys);
		szPropertys = TLBB_FixJingTong(szPropertys, SuperTooltips2:GetAuthorInfo(), SuperTooltips2:GetEquipQual());
		local szAuthor = SuperTooltips2:GetAuthorInfo();
		local szAuthor_2 = SuperTooltips2:GetAuthorInfo();
		local szExplain = SuperTooltips2:GetExplain();
		local nYuanbaotrade = SuperTooltips2:GetYuanbaoTradeFlag();
		local nGoodsProtect = SuperTooltips2:GetGoodsProtect_Goods();
		local ItemTitle = SuperTooltips2:GetTitle()
		local bShowExplainExtra = SuperTooltips2:LuaFnIsShowExplainExtra()
		local Item = SuperTooltips2:LuaFnGetItemTips()

		local infantpos1,infantxpos1 = string.find(ItemTitle, "Ði¬n t¸ch %-")
		if  infantpos1 ~= nil and  infantxpos1 ~= nil then
			PushEvent("SHOW_SUPERTOOLTIP2",2,ItemTitle)
			return
		end	
		----------------------------------------------------------------------

		if(nBieYeFurniture2 ~= nil and nBieYeFurniture2 ~= '') then
			--SuperTooltip2_BieYeFurniture_Text2:SetText(nBieYeFurniture2);
		end
		if(nBieYeFurniture3 ~= nil and nBieYeFurniture3 ~= '') then
			--SuperTooltip2_BieYeFurniture_Text3:SetText(nBieYeFurniture3);
		end

		--bi¬u hi®n trÕng thái tînh ð¥u
		local toDisplay = "SuperTooltip2_PageHeader";
		
		--h½n næa loÕi hình miêu tä

		if( typeDesc ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip2_ShortDesc";
		end

		--bäo thÕch bµ ph§n
		if type(nGemHoleCounts) == "number" and nGemHoleCounts>0 then 
			toDisplay = toDisplay .. ";SuperTooltip2_GemPart";
		end

		--nguyên bäo giao d¸ch
		if nYuanbaotrade == 0 then
			toDisplay = toDisplay .. ";SuperTooltip2_StaticPart_Yuanbaojiaoyi"
			SuperTooltip2_StaticPart_Yuanbaojiaoyi:SetText("#{YBSC_100111_87}")
		elseif nYuanbaotrade == 2 then
			toDisplay = toDisplay .. ";SuperTooltip2_StaticPart_Yuanbaojiaoyi"
			SuperTooltip2_StaticPart_Yuanbaojiaoyi:SetText("#{YBSC_100111_88}")
        end
        

	
		

		--ti«n tài 1
		if( nMoney1 ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip2_MoneyPart";
		end

		--ti«n tài 2
		if(nMoney2 ~= nil) then 
			toDisplay = toDisplay .. ";SuperTooltip2_MoneyPart2";
		end
		


		if nGoodsProtect == 1  then
			if(nBieYeFurniture1 == nil or nBieYeFurniture1 == '') then	
				toDisplay = toDisplay .. ";SuperTooltip2_Notice";
			end
		end

		--thuµc tính
		if(szPropertys ~= nil or bShowExplainExtra == 1) then 
			toDisplay = toDisplay .. ";SuperTooltip2_Property";
		end

		--tác giä
		if(szAuthor ~= nil) then 
			if descpos ~= 51 then
				toDisplay = toDisplay .. ";SuperTooltip2_Manufacturer_Frame";
			end
		end
		if bShowExplainExtra == 1 then
			toDisplay = toDisplay .. ";SuperTooltip2_Armor"
		end



		--k¬ lÕi giäi thích
		toDisplay = toDisplay .. ";SuperTooltip2_Explain";


		--bi¬u hi®n l¡p ráp nµi dung
		_SuperTooltip2_:SetProperty("PageElements", toDisplay);
		
		----------------------------------------------------------------------
		--bi¬u hi®n Tân nµi dung
		SuperTooltip2_StaticPart_Title:SetText(SuperTooltips2:GetTitle());
		SuperTooltip2_StaticPart_Item1:SetText(SuperTooltips2:GetDesc1());
		SuperTooltip2_StaticPart_Item2:SetText(SuperTooltips2:GetDesc2());
		SuperTooltip2_StaticPart_Item3:SetText(SuperTooltips2:GetDesc3());
		--SuperTooltip2_StaticPart_Item4:SetText(SuperTooltips2:GetDesc4());
		SuperTooltip2_StaticPart_Item4:SetText(SuperTooltips2:GetDesc4());
		local szDesc6 = SuperTooltips2:GetDesc6();
if szDesc6 then
    szDesc6 = string.gsub(szDesc6, "´©´ÌÉËº¦", "Sát thß½ng Xuyên Thích")
    szDesc6 = string.gsub(szDesc6, "´©´Ì·ÀÓù", "Xuyên Thích Phòng Ngñ")
    szDesc6 = string.gsub(szDesc6, "´©´ÌÉËº¦", "Sát thß½ng Xuyên Thích")
    szDesc6 = string.gsub(szDesc6, "´©´Ì·ÀÓù", "Xuyên Thích Phòng Ngñ")

end
		SuperTooltip2_StaticPart_Item6:SetText(szDesc6);
		local IsProtectd	=SuperTooltips2:GetDesc5();
		
		--SuperTooltip_StaticPart_Item5:SetText(SuperTooltips:GetDesc5());
		SuperTooltip2_StaticPart_Icon:SetImage(SuperTooltips2:GetIconName());
		SuperTooltip2_ShortDesc_Text:SetText(typeDesc);
		local Is_Equip_SL = 0
		if typeDesc ~= nil then
			for i= 11,21 do
				if i ~= 15 then
					local Pos1_SL,Pos2_SL = string.find(typeDesc, xSrtong[i].Tooltip)
					if Pos1_SL ~= nil and Pos2_SL ~= nil then
						Is_Equip_SL = 1
					end
				end
			end
		end
		local nZhiZunEquipType,nZhiZunAddPer,nZhiZunLevel = SuperTooltips2:GetEquipZhiZunType();
		nJingCuiType,nJingCui[1],nJingCui[2],nJingCui[3],nJingCui[4],nJingCui[5],nJingCui[6],nJingCui[7],nJingCui[8],nJingCui[9] = SuperTooltips2:GetEquipJingCuiType();
		SuperTooltip2_StaticPart_ZhiZun:SetText("");
		SuperTooltip2_StaticPart_Title:Show()
		SuperTooltip2_StaticPart_Title1:Hide()
		SuperTooltip2_StaticPart_Title2:Hide()
		SuperTooltip2_StaticPart_Animate:Hide()
		
		if nZhiZunEquipType == 1 then
			SuperTooltip2_StaticPart_Title:Hide()
			SuperTooltip2_StaticPart_Title2:Hide()
			SuperTooltip2_StaticPart_Animate:Show()
			SuperTooltip2_StaticPart_Title1:Show()
			SuperTooltip2_StaticPart_Title1:SetText("#W#b[Vß½ng Quy«n]"..SuperTooltips2:GetTitle())
			SuperTooltip2_StaticPart_Animate:SetProperty("Animate" , "ZhiZun_Flash_Small")
		elseif nZhiZunEquipType == 2 then
			SuperTooltip2_StaticPart_Title:Hide()
			SuperTooltip2_StaticPart_Title2:Show()
			SuperTooltip2_StaticPart_Animate:Show()
			SuperTooltip2_StaticPart_Title1:Hide()
			SuperTooltip2_StaticPart_Title2:SetText("#Y#b[Thiên ÐÕo]"..SuperTooltips2:GetTitle())
			SuperTooltip2_StaticPart_Animate:SetProperty("Animate" , "SuperEquip_Big")
		else
			SuperTooltip2_StaticPart_Title:Show()
			SuperTooltip2_StaticPart_Title1:Hide()
			SuperTooltip2_StaticPart_Title2:Hide()
			SuperTooltip2_StaticPart_Animate:Hide()
		end
		
		if nZhiZunAddPer > 0 and nZhiZunAddPer < 60 then
			SuperTooltip2_StaticPart_ZhiZun:SetText(string.format("#HThång linh ðµ: #cfff263%d/9#H(+%d%%)",tonumber(nZhiZunLevel),nZhiZunAddPer));
		elseif nZhiZunAddPer  >= 60 then
			SuperTooltip2_StaticPart_ZhiZun:SetText("#HThiên ðÕo: (+60%)");
		end
		-- bi¬u hi®n Ðiêu vån
		local dwIcon = SuperTooltips2:GetDiaowenIcon1()
		if (dwIcon ~= nil and dwIcon ~= "") then
			SuperTooltip2_StaticPart_DW:Show()
			SuperTooltip2_StaticPart_DW:SetProperty("Image", dwIcon)
		end
		
		-- bi¬u hi®n Ðiêu vån 2
		local dwIconEx = SuperTooltips2:GetDiaowenIcon2()
		if (dwIconEx ~= nil and dwIconEx ~= "") then
			SuperTooltip2_StaticPart_DW1:Show()
			SuperTooltip2_StaticPart_DW1:SetProperty("Image", dwIconEx)
		end

		if nGoodsProtect == 1 then
			if(nBieYeFurniture1 == nil or nBieYeFurniture1 == '') then	
				SuperTooltip2_Protect_Text:SetText("#{GDWPBH_090507_4}")
			else
				SuperTooltip2_BieYeFurniture_Protect_Text:SetText("#{GDWPBH_090507_4}")
			end
		else
			SuperTooltip2_Protect_Text:SetText("")
			SuperTooltip2_BieYeFurniture_Protect_Text:SetText("")
		end
		

	
		
		--tongxi modify bi¬u hi®n sao		
		local qual =SuperTooltips2:GetEquipQual();
		if(type(qual) == "number" and tonumber(qual)>0)then
			local nByQual = tonumber(qual)
			local starNum = 0;
			local nFit = 0;
			if nByQual> 100 then
				starNum = 8
				nFit = math.mod(nByQual,100)
				g_Fit9Txt:SetText("" .. nFit .. "/20")
				g_Fit9Title:Show();
				g_Fit9Txt:Show();
				g_FitTitle:Hide();
				g_FitTxt:Hide();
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
				starNum	= nByQual
				g_FitTitle:Hide();
				g_FitTxt:Hide();
				g_Fit9Title:Hide();
				g_Fit9Txt:Hide();
			end
			g_StarsNum = starNum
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
			SuperTooltip2_StaticPart_Icon_Protected:Show();
		end;
		--modify end
		local Darks = SuperTooltips2:GetDarks()
		if Darks == 1 then
			local StarsNum,nDarkLYDuAttr = SuperTooltips2:GetDarkPropertys()
			SuperTooltip2_ShowStar(StarsNum);
		end
		
		if( type(nGemHoleCounts) == "number" and nGemHoleCounts>0) then
			if(nGemHoleCounts > 0) then 
				SuperTooltip2_StaticPart_Gem1:Show();
			end
			
			if(nGemHoleCounts > 1) then 
				SuperTooltip2_StaticPart_Gem2:Show();
			end
			
			if(nGemHoleCounts > 2) then 
				SuperTooltip2_StaticPart_Gem3:Show();
			end
		
			if(nGemHoleCounts > 3) then 
				SuperTooltip2_StaticPart_Gem4:Show();
			end
			
			local gemIcon = SuperTooltips2:GetGemIcon1();
			if(gemIcon ~= "") then
				SuperTooltip2_StaticPart_Gem1:SetImage(gemIcon);
			end
			
			gemIcon = SuperTooltips2:GetGemIcon2();
			if(gemIcon ~= "") then
				SuperTooltip2_StaticPart_Gem2:SetImage(gemIcon);
			end
			
			gemIcon = SuperTooltips2:GetGemIcon3();
			if(gemIcon ~= "") then
				SuperTooltip2_StaticPart_Gem3:SetImage(gemIcon);
			end
			
			gemIcon = SuperTooltips2:GetGemIcon4();
			if(gemIcon ~= "") then
				SuperTooltip2_StaticPart_Gem4:SetImage(gemIcon);
			end
			
		end

		if(nMoney1 ~= nil)  then
			SuperTooltip2_StaticPart_Money_Text:SetText(szMoneyDesc1);
			SuperTooltip2_StaticPart_Money:SetProperty("MoneyNumber", tostring(nMoney1));
		end
		
		if(nMoney2 ~= nil)  then
			SuperTooltip2_StaticPart_Money_Text_2:SetText(szMoneyDesc2);
			SuperTooltip2_StaticPart_Money_2:SetProperty("MoneyNumber", tostring(nMoney2));
		end
		
		
		
		if(szAuthor ~= nil) then
			local strD = string.find(szAuthor,"&")
			if strD and strD >3 then
				local strName = string.sub(szAuthor,1,strD-1)
				SuperTooltip2_Manufacturer:SetText(strName);
			else
				SuperTooltip2_Manufacturer:SetText(szAuthor);
			end
		end
		--Newth¥n khí thuµc tính thu hoÕch
		if szPropertys ~= nil then
			local sPos1, ePos1 = string.find(szPropertys, "#SQ=")
			if sPos1 ~= nil and ePos1 ~= nil then
				local nSuperChar = string.sub(szPropertys,ePos1+1,ePos1+8)
				local nWeaponAttr = Lua_GetSuperWeaponSX(szAuthor)
				szPropertys= string.gsub(szPropertys,"#SQ="..nSuperChar,""..nWeaponAttr)
			end
		end
		---hào hi®p ¤n  
		if szPropertys ~= nil then
			local sPos1, ePos1 = string.find(szPropertys, "#XY=")
			if sPos1 ~=nil and ePos1 ~= nil then
				local nHXYId = string.sub(szPropertys,ePos1+1,ePos1+8)
				nHXYId = tonumber(nHXYId)
				SuperTooltip2_StaticPart_Title:SetText("#cFF0000"..SuperTooltips2:GetTitle());
				local nHXYShowData,nGrowLevel,nJudgeMsg,nIsKM,nDWPropertys = "",0,nil,0,""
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
		--===========================Long Vån
		if( szPropertys ~= nil) then 
			if typeDesc == "#cffcc99Long Vån" or typeDesc == "#cffcc99Long vån" then
				SuperTooltip2_StaticPart_Item2:SetText("#cC8B88EÐµ B«n: 200/200");
				SuperTooltip2_StaticPart_Item3:SetText("#cC8B88ES¯ l¥n có th¬ sØa: 3/3");
			end
		end	
		--*************************************************bang hµi Linh Bài *************************************************
		if typeDesc ~= nil and szPropertys ~= nil then
			local Pos1_LP,Pos2_LP = string.find(typeDesc, "LP_")
			if Pos1_LP ~= nil and Pos2_LP ~= nil then
				LP_Data = Split(typeDesc,"_")
				local LP_Level = tonumber(LP_Data[2])
				SuperTooltip2_StaticPart_Item2:SetText("#cC8B88EÐµ B«n: 200/200");
				SuperTooltip2_StaticPart_Item3:SetText("#cC8B88ES¯ l¥n có th¬ sØa: 3/3");
				SuperTooltip2_ShortDesc_Text:SetText("#cC8B88EBang Hµi Linh Bài");
				local ShowLPMsg,nStarNum_LP = Lua_GetLingPaiPropertys(szAuthor,LP_Level)
				local sPos1, ePos1 = string.find(szPropertys, "# LP=")
				if sPos1 ~=nil and ePos1 ~= nil then
					local str = string.sub(szPropertys,ePos1+1,ePos1+8)
					szPropertys= string.gsub(szPropertys,"# LP="..str,""..ShowLPMsg)
				end
				SuperTooltip2_ShowStar(nStarNum_LP)	

			end
		end
		--===========================Linh Bài Bäo Châu
		local LS_Pos1,LS_Pos2 = string.find(ItemTitle, "Bäo Châu%-") -------????????????
		if  LS_Pos1 ~= nil and LS_Pos2 ~= nil and typeDesc ~= nil and nLPGemMsg[string.sub(typeDesc,-1)] ~= nil then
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

				end
			else
				szPropertys = szPropertys.."#c009933C¤p trß·ng thành: 1".."\n"
				local LS_Sign = string.sub(typeDesc,string.len(typeDesc),string.len(typeDesc))
				szPropertys = szPropertys.."#cfabf8fLinh Bài ðßþc khäm: "..nLPGemMsg[LS_Sign][2]..nLPGemMsg[LS_Sign][3].."\n"
	
				--trñc tiªp cam ch¸u mµt b§c
			end
			SuperTooltip2_ShortDesc_Text:SetText("#cC8B88ETÑ Tßþng Bäo Châu");
		end
		if bShowExplainExtra == 1 then
		
			local m_Level = 1;
			local m_Lestl = 0;
			local m_nLevel = 0;
			local m_RuZhen = 0;
			local nQuan = 0;
			local szIcon = SuperTooltips2:GetIconName()
			SuperTooltip2_StaticPart_Item3:SetText("");
			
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
			-- PushDebugMessage(""..szDesc1);
			local szPropertys =  "#G"..m_Level.." Giai tinh thÕch: #r#W"..string.format(szDesc1,Armor_JunWenXin_GetPercentageString(nData1)).."%#r"
			local typeDesc = "#cffcc99c¯ h°n tinh thÕch"
			if ArmorType == 4 then
				typeDesc = "#cffcc99hµ th¬ tinh thÕch"
			end
			if m_Lestl > 0 then--and
				szIcon = DataPool:LuaFnGetUnderArmourJewelzIcon(Item, m_Lestl)
				SuperTooltip2_StaticPart_Item3:SetText("#cC8B88EDi®u giai: "..m_nLevel.." Giai" );
				szPropertys = szPropertys.."#G"..m_nLevel.." Giai di®u thÕch: #r#W"..DataPool_LuaFnGetUnderArmourPlateEffectDesc(m_Lestl, m_nLevel)
			end
			SuperTooltip2_StaticPart_Title:SetText(szName);
			SuperTooltip2_StaticPart_Icon:SetImage(szIcon);
			SuperTooltip2_StaticPart_Item1:SetText("#cC8B88ETinh giai: "..m_Level.." Giai");
			SuperTooltip2_StaticPart_Item2:SetText("");
			SuperTooltip2_ShortDesc_Text:SetText(typeDesc);
			SuperTooltip2_Manufacturer:SetText("");
			SuperTooltip2_Armor:SetText( "#GC¯ h°n tinh thÕch cùng hi®u quä loÕi hình tinh thÕch chï có th¬ vào tr§n 1 khöa; Hµ th¬ tinh thÕch chï có th¬ vào tr§n 1 khöa." )
			if m_RuZhen == 0 then
				SuperTooltip2_Explain:SetText("#c00ccffTinh tr§n tinh c¤p tång thêm#r#GTinh tr§n tinh c¤p #WðÕt #G3#W, #G6#W, #G9#W sao s¨ tång thêm hi®u quä cho #YTinh thÕch#W.");
			end
			if m_RuZhen == 1 and nQuan > 0 then
				nData1 = nData1+Quan
				SuperTooltip2_Explain:SetText("#c00ccffTinh tr§n tinh c¤p tång thêm#r#G"..nQuan.."#W sao tång thêm: #r"..string.format(szDesc2,Armor_JunWenXin_GetPercentageString(nData1)).."%");
			end
			SuperTooltip2_Property:SetText(szPropertys)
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
			szPropertys = string.gsub(szPropertys, "´©´ÌÉËº¦", "Sát thß½ng Xuyên Thích")
			szPropertys = string.gsub(szPropertys, "´©´Ì·ÀÓù", "Xuyên Thích Phòng Ngñ")
			SuperTooltip2_Property:SetText(szPropertys)
		end
		local desc1 = SuperTooltips2:GetDesc1();
		szExplain = szExplain or ""; desc1 = desc1 or ""; szExplain = string.gsub(szExplain, "£º", " :");
		desc1 = string.gsub(desc1, "£º", " :");
		szExplain = string.gsub(szExplain, "µ±Ç°µÈ¼¶", "C¤p hi®n tÕi");
		desc1 = string.gsub(desc1, "µ±Ç°µÈ¼¶", "C¤p hi®n tÕi");
		SuperTooltip2_StaticPart_Item1:SetText(desc1);
		SuperTooltip2_Explain:SetText(szExplain);
		

		
end

function SuperTooltip2_ShowStar(nStarNum)
	if(nStarNum<10) then
		for i=1,nStarNum do
			if nStarNum <=4 then
				g_Stars[i]:SetProperty("Animate", "Animate_StarNoFlash");
			else
				g_Stars[i]:SetProperty("Animate", "Animate_Star");
			end
			g_Stars[i]:Show();
		end;
		for i=nStarNum+1, 9 do
			g_Stars[i]:SetProperty("Animate", "Animate_StarDark");
			g_Stars[i]:Show();
		end
	end;
end
-------------------------------------------------------------------------------------------------------------------------------
--
-- thanh Không bi¬u hi®n vån bän
--
function SuperTooltip2_ClearText()
		SuperTooltip2_StaticPart_Title:SetText("");
		SuperTooltip2_StaticPart_Item1:SetText("");
		SuperTooltip2_StaticPart_Item2:SetText("");
		SuperTooltip2_StaticPart_Item3:SetText("");
		SuperTooltip2_StaticPart_Item4:SetText("");
		SuperTooltip2_StaticPart_Item6:SetText("");
		SuperTooltip2_StaticPart_DW:SetImage("")
		SuperTooltip2_StaticPart_DW:Hide()
		SuperTooltip2_StaticPart_DW1:SetImage("")
		SuperTooltip2_StaticPart_DW1:Hide()
		SuperTooltip2_Protect_Text:SetText("");
		SuperTooltip2_BieYeFurniture_Protect_Text:SetText("");
		SuperTooltip2_StaticPart_Gem1:SetImage("");
		SuperTooltip2_StaticPart_Gem2:SetImage("");
		SuperTooltip2_StaticPart_Gem3:SetImage("");
		SuperTooltip2_StaticPart_Gem4:SetImage("");
		SuperTooltip2_StaticPart_Gem1:Hide()
		SuperTooltip2_StaticPart_Gem2:Hide();
		SuperTooltip2_StaticPart_Gem3:Hide();
		SuperTooltip2_StaticPart_Gem4:Hide();
		
		SuperTooltip2_Explain:SetText("");
		SuperTooltip2_Property:SetText("");
		SuperTooltip2_Manufacturer:SetText("");
		SuperTooltip2_StaticPart_Icon_Protected:Hide();
		
		SuperTooltip2_BieYeFurniture_Text1:SetText("");
		--SuperTooltip2_BieYeFurniture_Text2:SetText("");
		--SuperTooltip2_BieYeFurniture_Text3:SetText("");

		g_FitTitle:Hide();
		g_FitTxt:Hide();
		g_Fit9Title:Hide();
		g_Fit9Txt:Hide();
		local starNum=9
		for i=1,starNum do
			g_Stars[i]:Hide();
		end;
		SuperTooltip2_BaiBingJingTong_Text:SetText("");
		
		
end

function SuperTooltip2_LClick()
	if( 1 == g_NeedClickHide and this:IsVisible()) then
		g_NeedClickHide = 0;
		this:Hide();
	end
end


function SuperTooltip2_OnMoved()
	

	
end

function SuperTooltip2_OnHide()

end
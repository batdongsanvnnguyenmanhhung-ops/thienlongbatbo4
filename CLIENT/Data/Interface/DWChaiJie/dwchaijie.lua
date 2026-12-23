--****************************
--µÒŒ∆≤Ω‚
--****************************
local MAX_OBJ_DISTANCE = 3.0
local g_CaredNpc = -1
local g_DWChaiJie_Item = -1

local g_DWChaiJie_Frame_UnifiedPosition;

local g_DWChaiJie_Confirmed = 0
local g_DWChaiJie_JCSNum = 0


--≤Ω‚–≈œ¢
local g_DWChaiJieInfo={
[2]={kangxing={28,2},jiankang={84,6},normal={28,2}},
[3]={kangxing={154,11},jiankang={462,33},normal={154,11}},
[4]={kangxing={854,61},jiankang={2562,183},normal={854,61}},
[5]={kangxing={2072,148},jiankang={6216,444},normal={2072,148}},
[6]={kangxing={4382,313},jiankang={13146,939},normal={4382,313}},
[7]={kangxing={8358,597},jiankang={25074,1791},normal={8358,597}},
[8]={kangxing={19712,1176},jiankang={59136,4224},normal={19712,1194}},
[9]={kangxing={48944,2684},jiankang={146832,8486},normal={48944,2702}},
[10]={kangxing={87164,5414},jiankang={261492,14318},normal={98924,5790}},
}

--=========================================================
-- ◊¢≤·¥∞ø⁄πÿ–ƒµƒÀ˘”– ¬º˛
--=========================================================
function DWChaiJie_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_DWCHAIJIE")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM",false)
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	--‘™±¶
	this:RegisterEvent("UPDATE_YUANBAO");
	--≤Ω‚»∑»œ
	this:RegisterEvent("SURE_DWCHAIJIE");
end

--=========================================================
-- ‘ÿ»Î≥ı ºªØ
--=========================================================
function DWChaiJie_OnLoad()
	g_DWChaiJie_Item = -1
	g_DWChaiJie_Confirmed = 0

	g_DWChaiJie_Frame_UnifiedPosition=DWChaiJie_Frame:GetProperty("UnifiedPosition");
end

--=========================================================
--  ¬º˛¥¶¿Ì
--=========================================================
function DWChaiJie_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20140612) then
		local xx = Get_XParam_INT(0)
		g_CaredNpc = DataPool:GetNPCIDByServerID(xx)
		if g_CaredNpc == -1 then
			PushDebugMessage("DÊ liÆu m·y ch¸ cÛ v§n ´")
			return
		end
		BeginCareObject_DWChaiJie()
		DWChaiJie_Clear()
		DWChaiJie_UpdateBasic()
		this:Show()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if (tonumber(arg0) ~= g_CaredNpc) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1=="destroy") then
			DWChaiJie_Close()
		end
	elseif (event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if (arg0~= nil and -1 == tonumber(arg0)) then
			return
		end
		if (g_DWChaiJie_Item == tonumber(arg0)) then
			DWChaiJie_Resume_DWInfo()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201401111 and this:IsVisible()) then
		if arg1 ~= nil then
			DWChaiJie_Update(arg1)
			DWChaiJie_UpdateBasic()
		end
	elseif (event == "RESUME_ENCHASE_GEM" and this:IsVisible()) then
		if (arg0 ~= nil) then
			DWChaiJie_Resume_DWInfo()
			DWChaiJie_UpdateBasic()
		end
	--≈≤◊ß
	elseif (event == "ADJEST_UI_POS" ) then
		DWChaiJie_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		DWChaiJie_Frame_On_ResetPos()
	--‘™±¶
	elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		DWChaiJie_UpdateBasic()
	elseif (event == "SURE_DWCHAIJIE") then
		g_DWChaiJie_Confirmed = 1
	end
end

--=========================================================
-- ∏¸–¬ª˘±æœ‘ æ–≈œ¢
--=========================================================
function DWChaiJie_UpdateBasic()
	DWChaiJie_SelfYuanBao:SetText(tostring(Player:GetData("YUANBAO")));
end

--=========================================================
-- ÷ÿ÷√ΩÁ√Ê
--=========================================================
function DWChaiJie_Clear()
	if g_DWChaiJie_Item ~= -1 then
		DWChaiJie_Object:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_DWChaiJie_Item, 0)
		g_DWChaiJie_Item = -1
	end

--	DWChaiJie_UpdateBasic()
	g_DWChaiJie_Confirmed = 0
	g_DWChaiJie_JCSNum = 0
	DWChaiJie_NeedYuanBao:SetText("")
	DWChaiJie_Quantity:SetText("")
end
function GetDiaowenId(nPos)
	--nDiaoWenID,nDiaoWenLevel,nDiaoWenType
	local nItemID = PlayerPackage:GetItemTableIndex(nPos)
	local nDiaoWenLevel,nDiaoWenType = -1,1
	--nDiaoWenType 1∆†Õ® 2ºıøπ 3øπ–‘
	if nItemID >= 30110001 and nItemID <= 30111770 then
		nDiaoWenLevel = math.mod(nItemID,10)
		if nDiaoWenLevel == 0 then --0??10?
			nDiaoWenLevel = 10
		end
		local DWName = PlayerPackage:GetItemName(nItemID)
		local nPos_1 = string.find(DWName,"Kh·ng")--???????????????????????
		if nPos_1 ~= nil then
			nDiaoWenType = 3
			local nPos_2 = string.find(DWName,"Gi‰m")
			if nPos_2 ~= nil then
				nDiaoWenType = 2
			end
		end
		return nItemID,nDiaoWenLevel,nDiaoWenType
	else
		return -1,-1
	end
end
--=========================================================
-- ∏¸–¬ΩÁ√Ê
--=========================================================
function DWChaiJie_Update(itemIndex)
	g_DWChaiJie_Confirmed = 0
	local index = tonumber(itemIndex)--????
	local theAction = EnumAction(index, "packageitem")

	if theAction:GetID() ~= 0 then
		-- ≈–∂œŒÔ∆∑ «∑ÒŒ™µÒŒ∆, »Áπ˚≤ª «, ÷±Ω”return
		local nDiaoWenID,nDiaoWenLevel,nDiaoWenType = GetDiaowenId(index)--????????
		if nDiaoWenID == -1 then
			PushDebugMessage("#{DWCJJ_140606_11}")
			return
		end

		-- ≈–∂œŒÔ∆∑ «∑Òº”À¯(‘⁄†‚∏ˆ¬ﬂº≠÷Æ«∞≥Ã–Ú“—æ≠≈–∂œ¡À)
		if PlayerPackage:IsLock(index) == 1 then
			PushDebugMessage("#{DWCJJ_140606_12}")
			return
		end
		if g_DWChaiJieInfo[nDiaoWenLevel]==nil then
--		if nDiaoWenLevel<2 or nDiaoWenLevel>10 then
			PushDebugMessage("#{DWCJJ_140606_11}")
			return
		end

		-- »Áπ˚ø†∏Òƒ⁄“—æ≠”–Õº—˘¡À, ÃÊªª÷Æ
		if g_DWChaiJie_Item ~= -1 then
			LifeAbility:Lock_Packet_Item(g_DWChaiJie_Item, 0)
		end
		DWChaiJie_Object:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(index, 1)
		g_DWChaiJie_Item = index

		if nDiaoWenType==1 then--??
			DWChaiJie_NeedYuanBao:SetText(g_DWChaiJieInfo[nDiaoWenLevel].normal[1])
			DWChaiJie_Quantity:SetText(g_DWChaiJieInfo[nDiaoWenLevel].normal[2])
			g_DWChaiJie_JCSNum = g_DWChaiJieInfo[nDiaoWenLevel].normal[2]
		elseif nDiaoWenType==2 then--??
			DWChaiJie_NeedYuanBao:SetText(g_DWChaiJieInfo[nDiaoWenLevel].jiankang[1])
			DWChaiJie_Quantity:SetText(g_DWChaiJieInfo[nDiaoWenLevel].jiankang[2])
			g_DWChaiJie_JCSNum = g_DWChaiJieInfo[nDiaoWenLevel].jiankang[2]
		elseif nDiaoWenType==3 then--??
			DWChaiJie_NeedYuanBao:SetText(g_DWChaiJieInfo[nDiaoWenLevel].kangxing[1])
			DWChaiJie_Quantity:SetText(g_DWChaiJieInfo[nDiaoWenLevel].kangxing[2])
			g_DWChaiJie_JCSNum = g_DWChaiJieInfo[nDiaoWenLevel].kangxing[2]
		end
	else
		DWChaiJie_Clear()
	end
end

--=========================================================
-- »°≥ˆ¥∞ø⁄ƒ⁄∑≈»ÎµƒŒÔ∆∑
--=========================================================
function DWChaiJie_Resume_DWInfo()
	if this:IsVisible() then
		DWChaiJie_Clear()
	end
end

--=========================================================
-- »∑∂®÷¥––π¶ƒ‹
--=========================================================
function DWChaiJie_OK_Clicked()
	-- ∞≤»´ ±º‰
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{DWCJJ_140606_21}")
		return
	end

	if g_DWChaiJie_Item==-1 then
		PushDebugMessage("#{DWCJJ_140606_13}")
		return
	end
	local nDiaoWenID,nDiaoWenLevel,nDiaoWenType=GetDiaowenId(g_DWChaiJie_Item)--????????
	if nDiaoWenID == -1 then
		PushDebugMessage("#{DWCJJ_140606_13}")
		return
	end
	-- ≈–∂œŒÔ∆∑ «∑Òº”À¯(‘⁄†‚∏ˆ¬ﬂº≠÷Æ«∞≥Ã–Ú“—æ≠≈–∂œ¡À)
	if PlayerPackage:IsLock(g_DWChaiJie_Item) == 1 then
		PushDebugMessage("#{DWCJJ_140606_14}")
		return
	end
	if g_DWChaiJieInfo[nDiaoWenLevel]==nil then
--	if nDiaoWenLevel<2 or nDiaoWenLevel>10 then
		PushDebugMessage("#{DWCJJ_140606_11}")
		return
	end
	local needYB=0
	if nDiaoWenType==1 then
		needYB=g_DWChaiJieInfo[nDiaoWenLevel].normal[1]
	elseif nDiaoWenType==2 then--??
		needYB=g_DWChaiJieInfo[nDiaoWenLevel].jiankang[1]
	elseif nDiaoWenType==3 then
		needYB=g_DWChaiJieInfo[nDiaoWenLevel].kangxing[1]
	end
	-- local nCurYB = Player:GetData("YUANBAO")
	-- if nCurYB<needYB then
		-- PushDebugMessage("ƒ„µƒ‘™±¶≤ª◊„£¨≤ªƒ‹≤Ω‚£°")
		-- return
	-- end
	
	-- if g_DWChaiJie_Confirmed ~= 1 then
		-- --∞Û∂®Ã· æ
		-- local nShowMsg = string.format("    #cfff263ƒ˙µ±«∞Ω´“™≤Ω‚£∫#G%s#cfff263£¨≤Ω‚–Ë“™œ˚∫ƒ‘™±¶£∫#G%s#cfff263£¨≤Ω‚∫ÛªÒµ√#G%s∏ˆ#GΩ≤œÀø#cfff263°£#r    µ„ª˜»∑∂®∞¥≈•∫Û£¨#G‘Ÿ¥Œµ„ª˜#cfff263µÒŒ∆≤Ω‚ΩÁ√Êµƒ»∑»œ∞¥≈•ÕÍ≥…±æ¥Œ≤Ÿ◊˜£¨»°œ˚≤Ÿ◊˜«Îπÿ±†ΩÁ√Ê°£",
						-- PlayerPackage:GetItemName(nDiaoWenID),
						-- tostring(needYB),
						-- tostring(g_DWChaiJie_JCSNum))
		-- GameProduceLogin:GameLoginShowSystemInfo( nShowMsg)
		-- g_DWChaiJie_Confirmed = 1;
		-- return
	-- end

-- --	PushDebugMessage("sure="..g_DWChaiJie_Confirmed)
	-- if g_DWChaiJie_Confirmed ==1 then
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("DoDiaowenAction")
			Set_XSCRIPT_ScriptID(809272)
			Set_XSCRIPT_Parameter(0, 103)
			Set_XSCRIPT_Parameter(1, g_DWChaiJie_Item)
			Set_XSCRIPT_Parameter(2, 0)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
		g_DWChaiJie_Confirmed = -1
	-- end

end

--=========================================================
-- πÿ±†ΩÁ√Ê
--=========================================================
function DWChaiJie_Close()
	this:Hide()
	return
end

--=========================================================
-- ΩÁ√Ê“˛≤ÿ
--=========================================================
function DWChaiJie_OnHiden()
	StopCareObject_DWChaiJie()
	DWChaiJie_Clear()
	return
end

--=========================================================
-- ø™ ºπÿ–ƒNPC£¨
-- ‘⁄ø™ ºπÿ–ƒ÷Æ«∞–Ë“™œ»»∑∂®†‚∏ˆΩÁ√Ê «≤ª «“—æ≠”–°∞πÿ–ƒ°±µƒNPC£¨
-- »Áπ˚”–µƒª∞£¨œ»»°œ˚“—æ≠”–µƒ°∞πÿ–ƒ°±
--=========================================================
function BeginCareObject_DWChaiJie()
	this:CareObject(g_CaredNpc, 1, "DWChaiJie")
	return
end

--=========================================================
-- Õ£÷π∂‘ƒ≥NPCµƒπÿ–ƒ
--=========================================================
function StopCareObject_DWChaiJie()
	this:CareObject(g_CaredNpc, 0, "DWChaiJie")
	g_CaredNpc = -1
	return
end


function DWChaiJie_Frame_On_ResetPos()
  DWChaiJie_Frame:SetProperty("UnifiedPosition", g_DWChaiJie_Frame_UnifiedPosition);
end

function DWChaiJie_ItemBtnRBClicked()
	DWChaiJie_Resume_DWInfo()
end
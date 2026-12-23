--ø®º∂∑˛ ∑œ∆∑ªÿ ’ 
--!!!reloadscript =Feipinhuishou
local g_Feipinhuishou_Frame_UnifiedPosition = 0

local MAX_OBJ_DISTANCE = 3.0
local g_Feipinhuishou_NpcId = -1;
local g_Feipinhuishou_TargetId = -1

local g_ItemPos = -1

--===============================================
-- PreLoad()
--===============================================
function Feipinhuishou_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)		--¿Îø™≥°æ∞
	this:RegisterEvent("ADJEST_UI_POS",false)				-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	
	this:RegisterEvent("FEIPINHUISHOU_ITEM",false)	-- ¥”±≥∞¸∑≈»Îµ¿æﬂ

	this:RegisterEvent("OBJECT_CARED_EVENT",false);           --ƒ≥¬ﬂº≠∂‘œÛµƒƒ≥–©∑¢…˙∏ƒ±‰£¨”√”⁄æ‡¿ÎNPCπª‘∂‘Úπÿ±’ΩÁ√Ê
end

--===============================================
-- OnLoad()
--===============================================
function Feipinhuishou_OnLoad()	
	g_Feipinhuishou_Frame_UnifiedPosition = Feipinhuishou_Frame:GetProperty("UnifiedPosition")

end

--===============================================
-- OnEvent()
--===============================================
function Feipinhuishou_OnEvent(event)
	if event == "HIDE_ON_SCENE_TRANSED" and this:IsVisible()then
		Feipinhuishou_OnHidden()
	elseif event == "ADJEST_UI_POS" and this:IsVisible()then
		Feipinhuishou_On_ResetPos()
	elseif event == "VIEW_RESOLUTION_CHANGED" and this:IsVisible()then
		Feipinhuishou_On_ResetPos()
	end
	if event == "OBJECT_CARED_EVENT" then
		if(tonumber(arg0) ~= g_Feipinhuishou_NpcId) then
			return;
		end
		
		--»Áπ˚∫ÕNPCµƒæ‡¿Î¥Û”⁄“ª∂®æ‡¿ÎªÚ’ﬂ±ª…æ≥˝£¨◊‘∂Øπÿ±’
		if arg1 == "distance" and tonumber( arg2 ) > MAX_OBJ_DISTANCE or arg1 == "destroy" then
			Feipinhuishou_OnClose()
		end
	
		return
	end
	
	if event == "FEIPINHUISHOU_ITEM" and this:IsVisible()then
		Feipinhuishou_UpdateItem(arg0)
	end

	if event == "UI_COMMAND" and tonumber(arg0) == 99814801 then
		local updateOrOpen = Get_XParam_INT(0)
		if(updateOrOpen == 0)then
			g_Feipinhuishou_TargetId = Get_XParam_INT( 1 )
			Feipinhuishou_BeginCareObject( g_Feipinhuishou_TargetId )
			Feipinhuishou_Open()
		elseif(updateOrOpen == 1)then
			Feipinhuishou_UpdateItem(-1)
		end
		
	end
end

function Feipinhuishou_Open()
	this:Show()
	OpenWindow("Packet")
	Feipinhuishou_UpdateItem(-1)
end

function Feipinhuishou_UpdateItem(index)

	Feipinhuishou_AfterText1:Show()
	Feipinhuishou_AfterText2:Show()
	Feipinhuishou_AfterText3:Hide()
	Feipinhuishou_AfterText4:Hide()
	
	if(tonumber(index) < 0 or index == nil)then

		Feipinhuishou_BeforeIcon:SetActionItem(-1)

		if (g_ItemPos ~= -1) then
			LifeAbility:Lock_Packet_Item( g_ItemPos, 0 )
			g_ItemPos = -1
		end

		Feipinhuishou_AfterText1:SetText("#{BJKJ_220701_8}")
		Feipinhuishou_AfterText2:SetProperty("MoneyNumber", 0);

	else
		local BagPos = tonumber(index)

		--≈–∂œ  «∑Ò∞≤»´ ±º‰ƒ⁄
		if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
			PushDebugMessage("#{ZZZB_150811_15}")
			return
		end

		-- ≥©”Œ+ ”≤º˛√‹±£ ∂˛º∂√‹¬Î µÁª∞√‹±£ºÏ≤È
		if CheckPhoneMibaoAndMinorPassword() ~= 1 then			
			return
		end

		--≈–∂œ  «∑Ò“—º”À¯
		if (PlayerPackage:IsLock(BagPos) == 1) then
			PushDebugMessage("#{BJKJ_220701_11}")
			return
		end

		--≈–∂œ  «∑Ò «ø…ªÿ ’µ¿æﬂ
		local itemid = PlayerPackage:GetItemTableIndex(BagPos)
		if(itemid < 0)then
			return
		end
		local awardType,awardNum = LuaFnGetFeiPinHuiShouInfo(itemid)
		if(awardType == nil)then
			PushDebugMessage("#{BJKJ_220701_13}")
			return
		end

		--«Â≥˝µ±«∞µ¿æﬂ
		Feipinhuishou_BeforeIcon:SetActionItem(-1)
		if (g_ItemPos ~= -1) then
			LifeAbility:Lock_Packet_Item( g_ItemPos, 0 )
			g_ItemPos = -1
		end

		--À¯∂®µ¿æﬂ
		LifeAbility:Lock_Packet_Item( BagPos, 1 )
		g_ItemPos = BagPos

		local nItemNum = PlayerPackage:GetBagItemNum(BagPos);

		local theAction = DataPool:CreateActionItemForShow(itemid, nItemNum)
		if (theAction:GetID() == 0) then
			return
		end

		Feipinhuishou_BeforeIcon:SetActionItem(theAction:GetID())
		
		if(awardType == 0)then
			Feipinhuishou_AfterText2:SetProperty("MoneyNumber", awardNum * nItemNum);
		else
			Feipinhuishou_AfterText4:Show()
			Feipinhuishou_AfterText4:SetText("#cfff263Sau khi thu h∞i cÛ th¨ nhßn KNB KhÛa: ")
			Feipinhuishou_AfterText2:Hide()
			Feipinhuishou_AfterText3:Show()
			Feipinhuishou_AfterText3:SetText("#G"..tostring(awardNum * nItemNum))
		end
		
	end
end

function Feipinhuishou_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_ScriptID( 998148 )
		Set_XSCRIPT_Function_Name( "GetAward" )
		Set_XSCRIPT_Parameter(0, g_ItemPos)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function Feipinhuishou_Clear()
	Feipinhuishou_UpdateItem(-1)
end

function Feipinhuishou_OnClose()
	Feipinhuishou_OnHidden()
end

function Feipinhuishou_OnHidden()
	Feipinhuishou_UpdateItem(-1)
	Feipinhuishou_StopCareObject()
    this:Hide();
end

--=========================================================
-- ΩÁ√ÊŒª÷√
--=========================================================
function Feipinhuishou_On_ResetPos()
	Feipinhuishou_Frame:SetProperty("UnifiedPosition", g_Feipinhuishou_Frame_UnifiedPosition)
end

--=========================================================
--ø™ ºπÿ–ƒNPC£¨
--‘⁄ø™ ºπÿ–ƒ÷Æ«∞–Ë“™œ»»∑∂®’‚∏ˆΩÁ√Ê «≤ª «“—æ≠”–°∞πÿ–ƒ°±µƒNPC£¨
--»Áπ˚”–µƒª∞£¨œ»»°œ˚“—æ≠”–µƒ°∞πÿ–ƒ°±
--=========================================================
function Feipinhuishou_BeginCareObject( objCaredId )
	g_Feipinhuishou_NpcId = DataPool : GetNPCIDByServerID( objCaredId )
	if g_Feipinhuishou_NpcId == -1 then
		this : Hide()
		return
	end
	this : CareObject( g_Feipinhuishou_NpcId, 1, "Feipinhuishou" )
end

--=========================================================
--Õ£÷π∂‘ƒ≥NPCµƒπÿ–ƒ
--=========================================================
function Feipinhuishou_StopCareObject()
	this : CareObject( g_Feipinhuishou_NpcId, 0, "Feipinhuishou" )
	g_Feipinhuishou_NpcId = -1
end
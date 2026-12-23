local MAX_OBJ_DISTANCE = 3.0

local g_GemTableIndex = -1

local g_NeedItemPos = -1
local g_NeedItemID = -1
local g_NeedItemID2 = -1

local g_NeedMoney = 0

local g_NotifyBind = 1

local g_ActionButton_Gem
local g_ActionButton_GemNew

local ObjCaredID = -1

local npcObjId = -1

local g_GemMelting_Frame_UnifiedPosition

local g_DummyGemLayed = 2
local g_DummyNewGem = 3

function GemMelting_PreLoad()

	this:RegisterEvent("UPDATE_GEMMELTING")
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)
	this:RegisterEvent("MONEY_CHANGE",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	
end

function GemMelting_OnLoad()

	g_ActionButton_Gem = GemMelting_GemItem1
	g_ActionButton_GemNew = GemMelting_ProductItem
	g_GemMelting_Frame_UnifiedPosition = GemMelting_Frame:GetProperty("UnifiedPosition")

end

function GemMelting_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 112237 then
		GemMelting_Clear()
		local GemUnionPos = Variable:GetVariable("GemUnionPos")
		if(GemUnionPos ~= nil) then
		  GemMelting_Frame:SetProperty("UnifiedPosition", GemUnionPos)
		end
		GemMelting_FenYe3:SetCheck(1)
		this:Show()

	elseif event == "OBJECT_CARED_EVENT" and this:IsVisible() then

		if(tonumber(arg0) ~= ObjCaredID) then
			return
		end
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			GemMelting_Close()
		end

	elseif event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() then

		if arg0 == nil or tonumber(arg0) == -1 then
			return
		end
		
		GemMelting_RefreshItem()

	elseif event == "UPDATE_GEMMELTING" then

		if arg0 == nil or arg1 == nil then
			return
		end
		GemMelting_Update(tonumber(arg0),tonumber(arg1))

	elseif event == "MONEY_CHANGE" then

		GemMelting_CurrentMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")) )
	elseif event == "MONEYJZ_CHANGE" then

		GemMelting_CurrentJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )   --???? Vega

	elseif event == "RESUME_ENCHASE_GEM" and this:IsVisible() then

		local NumArg0 = tonumber(arg0)
		if NumArg0 == 61 then
			GemMelting_Resume_Item(1)
		elseif NumArg0 == 62 then
			GemMelting_Resume_Item(2)
		end
		
	elseif event == "ADJEST_UI_POS" then
		GemMelting_Frame_On_ResetPos()
		
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		GemMelting_Frame_On_ResetPos()

	end

end

--trùng trí m£t biên
function GemMelting_Clear()

	if g_NeedItemPos ~= -1 then
		LifeAbility:Lock_Packet_Item(g_NeedItemPos,0)
		g_NeedItemPos = -1
	end
	
	if g_GemTableIndex ~= -1 then
		LifeAbility:Lock_Packet_ItemByID(g_GemTableIndex,0)
		g_GemTableIndex = -1
	end

	g_ActionButton_Gem:SetActionItem(-1)
	g_ActionButton_GemNew:SetActionItem(-1)

	GemMelting_NeedItem:SetToolTip("")
	GemMelting_NeedItem:SetActionItem(-1)
		
	GemMelting_NeedMoney:SetProperty("MoneyNumber", "")
	GemMelting_CurrentMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")) )
	GemMelting_CurrentJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )

	
	g_NeedItemID = -1
	g_NeedItemID2 = -1

	g_NeedMoney = 0

	g_NotifyBind = 1

	GemMelting_Accept:Disable()

end

--ð±i m¾i m£t biên
function GemMelting_Update( pos_ui, pos_packet )


	if pos_ui == 1 then
		GemMelting_UpdateGemItem( pos_ui, pos_packet )
	elseif pos_ui == 2 then
		GemMelting_UpdateNeedItem( pos_ui, pos_packet )
	end

end

--ð±i m¾i bäo thÕch ô vuông
function GemMelting_UpdateGemItem( pos_ui, pos_packet )

	--hay không thêm khóa. . . .
	if PlayerPackage:IsLock(pos_packet) == 1 then
		PushDebugMessage("#{Item_Locked}")
		return
	end

	--phäi là bäo thÕch. . . .
	local Item_Class = PlayerPackage:GetItemSubTableIndex(pos_packet,0)
	if Item_Class ~= 5 then
		PushDebugMessage("#{JKBS_081021_006}")
		return
	end

	local nItemTableIndex = PlayerPackage:GetItemTableIndex(pos_packet)

	--thu hoÕch luy®n tin tÑc. . . .
	local CurProductID = -1
	local CurNeedItemID = -1
	local CurNeedMoney = 0
	local CurNeedItemID2 = -1
	CurProductID, CurNeedItemID, CurNeedMoney, CurNeedItemID2 = GemMelting:GetGemMeltingInfo(nItemTableIndex)
	if -1 == CurProductID then
		PushDebugMessage("#{JKBS_081021_007}")
		return
	end
	
	g_ActionButton_Gem:SetActionItem(-1)
	g_ActionButton_GemNew:SetActionItem(-1)
	if g_GemTableIndex ~= -1 then
		LifeAbility:Lock_Packet_ItemByID(g_GemTableIndex,0)
		g_GemTableIndex = -1
	end

	DataPool:Lua_GemMeltingLayedItem_Update(nItemTableIndex)
	
	local layedGemItem = EnumAction(g_DummyGemLayed, "Gem_Layed")
	if layedGemItem:GetID() ~= 0 then
		g_ActionButton_Gem:SetActionItem(layedGemItem:GetID())
		LifeAbility:Lock_Packet_ItemByID(nItemTableIndex,1)
		g_GemTableIndex = nItemTableIndex
	end
	
	local newGemItem = EnumAction(g_DummyNewGem, "Gem_Layed")
	if newGemItem:GetID() ~= 0 then
		g_ActionButton_GemNew:SetActionItem(newGemItem:GetID())
	end
	
	GemMelting_Accept:Disable()	
	--phán ðoán phía trß¾c phù hay không phù hþp
	if g_NeedItemPos ~= -1 then
	
		local nNeedItemTableIndex = PlayerPackage:GetItemTableIndex(g_NeedItemPos)
		
		if CurNeedItemID ~= nNeedItemTableIndex and CurNeedItemID2 ~= nNeedItemTableIndex then
			GemMelting_NeedItem:SetActionItem(-1)
			LifeAbility:Lock_Packet_Item(g_NeedItemPos,0)
			g_NeedItemPos = -1
		else
			local nGemCount = PlayerPackage:Lua_GetUnLockItemCount(g_GemTableIndex)
	
			if nGemCount >= 3 then
				--b¡t ð¥u dùng luy®n cái nút
				GemMelting_Accept:Enable()
			end
		end
	end
	
	g_NeedItemID = CurNeedItemID
	g_NeedItemID2 = CurNeedItemID2
	local needItem = "#{BSRL_90512_11}#{_ITEM"..CurNeedItemID.."}"
	if(CurNeedItemID2 ~=-1 ) then
		needItem = needItem.."Ho£c#{_ITEM"..CurNeedItemID2.."}"
	end
	GemMelting_NeedItem:SetToolTip(needItem)

	--bi¬u hi®n s· nhu ti­n s±
	g_NeedMoney = CurNeedMoney
	GemMelting_NeedMoney:SetProperty("MoneyNumber", tostring(g_NeedMoney))

end

--ð±i m¾i luy®n phù ô vuông
function GemMelting_UpdateNeedItem( pos_ui, pos_packet )

	--hay không thêm khóa
	if PlayerPackage:IsLock(pos_packet) == 1 then
		PushDebugMessage("#{Item_Locked}")
		return
	end

	--ki¬m tra ðo lß¶ng hay không ðã thä bäo thÕch
	if g_GemTableIndex == -1 then
		PushDebugMessage("#{JKBS_081022_001}")
		return
	end
	
	--hay không là c¥n v§t ph¦m
	if PlayerPackage:GetItemTableIndex( pos_packet ) ~= g_NeedItemID and PlayerPackage:GetItemTableIndex( pos_packet ) ~= g_NeedItemID2 then
		local needItem = "#{JKBS_081021_010}#{_ITEM"..g_NeedItemID.."}"
		if(g_NeedItemID2 ~=-1 ) then
			needItem = needItem.."Ho£c#{_ITEM"..g_NeedItemID2.."}"
		end
		PushDebugMessage(needItem)
		return
	end

	--ð±i m¾i nhu c¥u v§t ph¦m cách Action
	local theAction = EnumAction(pos_packet, "packageitem");
	if theAction:GetID() == 0 then
		return
	end

	if g_NeedItemPos ~= -1 then
		LifeAbility : Lock_Packet_Item(g_NeedItemPos,0)
	end

	g_NeedItemPos = pos_packet;
	LifeAbility:Lock_Packet_Item( g_NeedItemPos, 1 )
	GemMelting_NeedItem:SetActionItem(theAction:GetID())
	
	local nGemCount = PlayerPackage:Lua_GetUnLockItemCount(g_GemTableIndex)
	
	if nGemCount >= 3 then
		--b¡t ð¥u dùng luy®n cái nút
		GemMelting_Accept:Enable()
	end
	
	g_NotifyBind = 1


end

--rõ ràng ActionButton
function GemMelting_Resume_Item( nIndex )

	--nªu là di tr× bäo thÕch ô vuông lý bäo thÕch. . . .
	if nIndex == 1 then
		GemMelting_Clear()
		return
	end

	--rõ ràng nhu c¥u v§t ph¦m. . . .
	LifeAbility:Lock_Packet_Item( g_NeedItemPos, 0 )
	GemMelting_NeedItem:SetActionItem(-1)
	g_NeedItemPos = -1

	--c¤m dùng luy®n cái nút. . . .
	GemMelting_Accept:Disable()

end

function GemMelting_RefreshItem()
		
	if g_GemTableIndex ~= -1 then
		
		g_ActionButton_Gem:SetActionItem(-1)
		g_ActionButton_GemNew:SetActionItem(-1)
		LifeAbility:Lock_Packet_ItemByID(g_GemTableIndex,0)
	
		DataPool:Lua_GemMeltingLayedItem_Update(g_GemTableIndex)

		local layedGemItem = EnumAction(g_DummyGemLayed, "Gem_Layed")
		if layedGemItem:GetID() ~= 0 then
			g_ActionButton_Gem:SetActionItem(layedGemItem:GetID())
			LifeAbility:Lock_Packet_ItemByID(g_GemTableIndex,1)
		end

		local newGemItem = EnumAction(g_DummyNewGem, "Gem_Layed")
		if newGemItem:GetID() ~= 0 then
			g_ActionButton_GemNew:SetActionItem(newGemItem:GetID())
		end		
		
		if g_NeedItemPos ~=  -1 then
			
			local nGemMeltingItemTableIndex = PlayerPackage:GetItemTableIndex(g_NeedItemPos)
			
			local CurProductID, CurNeedItemID, CurNeedMoney, CurNeedItemID2 = GemMelting:GetGemMeltingInfo( g_GemTableIndex )
			
			if CurNeedItemID ~= nGemMeltingItemTableIndex and CurNeedItemID2 ~= nGemMeltingItemTableIndex then
				GemMelting_NeedItem:SetActionItem(-1)
				LifeAbility:Lock_Packet_Item(g_NeedItemPos,0)
				g_NeedItemPos = -1
				GemMelting_Accept:Disable()
			else
				local nGemCount = PlayerPackage:Lua_GetUnLockItemCount(g_GemTableIndex)
	
				if nGemCount >= 3 then
					GemMelting_Accept:Enable()
				else
					GemMelting_Accept:Disable()
				end
			end
		else
			GemMelting_Accept:Disable()
		end
	
	else
		GemMelting_Clear()
	end

end

--xác ð¸nh
function GemMelting_Buttons_Clicked()

	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then			
		return
	end
	
	--phán ðoán hay không Vi an toàn th¶i gian
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end
	
	--ki¬m tra ðo lß¶ng hay không ðã thä bäo thÕch
	if g_GemTableIndex == -1 then
		return
	end
	
	--ti­n hay không ðü
	local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")
	if selfMoney < g_NeedMoney then
		PushDebugMessage( "#{JKBS_081021_011}" )
		return
	end

	--ki¬m tra ðo lß¶ng buµc ð¸nh trÕng thái
	local bHaveBind = 0
	if GetItemBindStatus(g_NeedItemPos) == 1 then
		bHaveBind = 1
	end
	
	local nBindGemCount = PlayerPackage:Lua_GetUnLockBindItemCount(g_GemTableIndex)
	if nBindGemCount > 0 then
		bHaveBind = 1	
	end

	--nªu có buµc ð¸nh t¡c c¥n nêu lên
	if bHaveBind == 1 and g_NotifyBind == 1 then
		ShowSystemInfo("JKBS_081022_003")
		g_NotifyBind = 0
		return
	end

	--luy®n
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnGemMelting")
		Set_XSCRIPT_ScriptID(800118)
		Set_XSCRIPT_Parameter(0,g_GemTableIndex)
		Set_XSCRIPT_Parameter(1,g_NeedItemPos)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

--ðóng cØa
function GemMelting_Close()
	this:Hide();
	StopCareObject_GemMelting()
	GemMelting_Clear();
end

--m£t biên che d¤u
function GemMelting_OnHide()
	StopCareObject_GemMelting()
	GemMelting_Clear();
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_GemMelting()

end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_GemMelting()

end

function GemMelting_Frame_On_ResetPos()
	GemMelting_Frame:SetProperty("UnifiedPosition", g_GemMelting_Frame_UnifiedPosition);
end

--TABm£t biên c¡t
function GemMelting_ChangeTabIndex( nIndex )
	

	local nUI = 0
	if 1 == nIndex then
		nUI = 23
	elseif 2 == nIndex then
		nUI = 112236
	elseif 3 == nIndex then
		return 0
	elseif 4 == nIndex then
		nUI = 201210120
	elseif 5 == nIndex then
		nUI = 201210121
	elseif 6 == nIndex then
		nUI = 201408140
	end
	PushEvent("UI_COMMAND", nUI)
end
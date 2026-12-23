--*********************
--giäm kháng Song thuµc tính ThÕch Ð¥u hþp thành m£t biên
--viªt thái thái r¤t ghê t·m, ðãi sØa sang lÕi
--TODO c¥n bao nhiêu ti«n, khi nào thì bi¬u hi®n, bi¬u hi®n có v¤n ð«
--*********************

local MAX_OBJ_DISTANCE = 3.0
local ObjCaredIDID = -1

local g_Gemzhuoke_Frame_UnifiedPosition

local Gemzhuoke_MainABT = ""
local Gemzhuoke_MainID = -1

local Gemzhuoke_AssistABT = ""
local Gemzhuoke_AssistID = -1

local Gemzhuoke_MaterABT = ""
local Gemzhuoke_MaterPos = -1

local Gemzhuoke_ProductABT = ""
local Gemzhuoke_ProductID = -1--???

local g_NeedMoney = 50000 --5J

local g_DummyMainGemLayed = 4
local g_DummySubGemLayed = 5

--tÕm th¶i không c¥n tñ ði¬n, ðãi xác nh§n
local g_TipsKinds={
	"Thu¥n T¸nh Hoàng Tinh ThÕch",
	"Thu¥n T¸nh Lam Tinh ThÕch",
	"Thu¥n T¸nh H°ng Tinh ThÕch",
	"Thu¥n T¸nh Løc Tinh ThÕch",
	"Tinh thu¥n hoàng tinh thÕch ·ti«n lãi",
	"Tinh thu¥n lam tinh thÕch ·ti«n lãi",
	"Tinh thu¥n h°ng tinh thÕch ·ti«n lãi",
	"Tinh thu¥n løc tinh thÕch ·ti«n lãi",
}

local g_ZhuoKeFu={38000446, 38000445}--??????
local g_ShowBind = 0


function Gemzhuoke_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_DOUBLEGEM_ZHUOKE")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)				-- ???????????…
	this:RegisterEvent("RESUME_ENCHASE_GEM",false)

	this:RegisterEvent("MONEY_CHANGE",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end


function Gemzhuoke_OnLoad()

	Gemzhuoke_MainABT = Gemzhuoke_Object
	Gemzhuoke_AssistABT = Gemzhuoke_Object2
	Gemzhuoke_MaterABT = Gemzhuoke_Object6
	Gemzhuoke_ProductABT = Gemzhuoke_Object7
	g_Gemzhuoke_Frame_UnifiedPosition=Gemzhuoke_Frame:GetProperty("UnifiedPosition")
	
end


function Gemzhuoke_OnEvent( event )
	
	if ( event=="UI_COMMAND" and tonumber(arg0) == 201210120 ) then
	
		Gemzhuoke_Clear(1)
		Gemzhuoke_ShowMoneyInfo()
		g_ShowBind=0
		local GemUnionPos = Variable:GetVariable("GemUnionPos")
		if(GemUnionPos ~= nil) then
		  Gemzhuoke_Frame:SetProperty("UnifiedPosition", GemUnionPos)
		end
		Gemzhuoke_FenYe4:SetCheck(1)
		this:Show()
		
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 ) then
		if this:IsVisible() then
			local pos_packet = tonumber(arg1)
			Gemzhuoke_Update(pos_packet);
			g_ShowBind=0
		end
	elseif event == "OBJECT_CARED_EVENT" and this:IsVisible() then

		if tonumber(arg0) ~= ObjCaredID then
			return
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if (arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1 == "destroy" then
			Gemzhuoke_OnHiden()
		end
		
	elseif (event == "MONEY_CHANGE" or event =="MONEYJZ_CHANGE") and this:IsVisible() then
		
		
		Gemzhuoke_ShowMoneyInfo()
	elseif event == "ADJEST_UI_POS" then
		
		Gemzhuoke_Frame_On_ResetPos()
		
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		
		Gemzhuoke_Frame_On_ResetPos()
		
	end
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function Gemzhuoke_BeginCareObject()

end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function Gemzhuoke_StopCareObject()

end

--=========================================================
--trùng trí m£t biên
--=========================================================
function Gemzhuoke_Clear(all)

	if Gemzhuoke_MainID ~= -1 then
		LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_MainID,0)
		Gemzhuoke_MainID = -1
	end
	Gemzhuoke_MainABT:SetActionItem(-1)

	if Gemzhuoke_AssistID ~= -1 then
		LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_AssistID,0)
		Gemzhuoke_AssistID = -1
	end
	Gemzhuoke_AssistABT:SetActionItem(-1)

	if all == 1 then
		if Gemzhuoke_MaterPos ~= -1 then
			LifeAbility:Lock_Packet_Item(Gemzhuoke_MaterPos,0)
			Gemzhuoke_MaterPos = -1
		end
		Gemzhuoke_MaterABT:SetActionItem(-1)
	end
	
	Gemzhuoke_ProductABT:SetActionItem(-1)
	Gemzhuoke_ProductID = -1

	Gemzhuoke_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	Gemzhuoke_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))

	Gemzhuoke_OK:Disable()
	g_ShowBind = 0
end

--=========================================================
--ð±i m¾i m£t biên
--=========================================================
function Gemzhuoke_Update(pos_packet)

	local theAction = EnumAction(pos_packet, "packageitem")
	if (theAction:GetID() == 0) then
		return
	end
	local ID = PlayerPackage:GetItemTableIndex( pos_packet )
	--bäo thÕch tào v¸
	if ID >= 50000000 and ID <= 50999999 then
		--khóa ån kh¾p · s¯ hi®u trung tiªn hành r°i phán ðoán
		--phäi là bäo thÕch. . . .
		local Item_Class = PlayerPackage:GetItemSubTableIndex(pos_packet,0)
		if Item_Class ~= 5 then
			return
		end

		local GemLevel = PlayerPackage:GetItemSubTableIndex(pos_packet,1)--??
		local GemType = PlayerPackage:GetItemSubTableIndex(pos_packet,2)
		local GemIndex = PlayerPackage:GetItemSubTableIndex(pos_packet,3)--?index
		local GemCarryID = PlayerPackage:GetItemTableIndex( pos_packet )
		
		--th¡ng lþi bäo thÕch nß¾c chäy  giäm kháng tính ThÕch Ð¥u
		if GemType == 21 then

			--ngß¶i ch½i ði¬m ðánh th¡ng lþi bäo thÕch hay không là mµt cái chßa mài kh¡c C¤p 3 ho£c C¤p 3 ðã ngoài th¡ng lþi bäo thÕch
			if GemLevel<3 or GemIndex>100 then
				PushDebugMessage( "#{BSZK_121012_16}" )--???3??3????????????
				return
			end

			--trùng trí m£t biên. . . .
			Gemzhuoke_Clear(0)
			--ngß¶i ch½i hay không ðã · 1 hào v¸ trí ð¬ ð£t mµt cái chßa mài kh¡c C¤p 3 ho£c C¤p 3 ðã ngoài th¡ng lþi bäo thÕch
			if Gemzhuoke_MainID ~= -1 then--???
				Gemzhuoke_MainABT:SetActionItem(-1)
				LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_MainID,0)
				Gemzhuoke_MainID = -1
			end
			

			

			if theAction:GetID() ~= 0 then
				Gemzhuoke_MainABT:SetActionItem(theAction:GetID())
				LifeAbility:Lock_Packet_ItemByID(GemCarryID,1)
				Gemzhuoke_MainID = GemCarryID
			end
			
			Gemzhuoke_LightZhuoKeBTN()

		--trí tu® bäo thÕch nß¾c chäy  thuµc tính công kích ThÕch Ð¥u
		elseif GemType == 2 then

			--ngß¶i ch½i hay không ðã · 1 hào v¸ trí ð¬ ð£t mµt cái chßa mài kh¡c C¤p 3 ho£c C¤p 3 ðã ngoài th¡ng lþi bäo thÕch
			if Gemzhuoke_MainID == -1 then
				PushDebugMessage( "#{BSZK_121012_18}" )--?????????????3??3????????
				return
			end

			local GemMainLevel = Gemzhuoke_GetGemLevel(Gemzhuoke_MainID)	--??
			local GemMainIndex = Gemzhuoke_GetGemIndex(Gemzhuoke_MainID) 	--?index??

			--chü bäo thÕch tên
			if GemMainIndex < 1 or GemMainIndex > 8 then
				return
			end
			
			if GemLevel > GemMainLevel then
				local gemName = DataPool:Lua_GetItemNameByIndex( Gemzhuoke_MainID )
				local szShow = ScriptGlobal_Format( "#{BSZK_121012_19}", gemName, GemMainLevel, GemMainLevel, g_TipsKinds[GemMainIndex])
				PushDebugMessage(szShow)
				return
			end

			--hay không có th¬ hþp thành
			local nAssistGemCount, nProductID = PlayerPackage:GetDoubleGemInfo(Gemzhuoke_MainID, GemCarryID)
			
			if nAssistGemCount < 0 then
				local gemName = DataPool:Lua_GetItemNameByIndex(Gemzhuoke_MainID)
				local szShow = ScriptGlobal_Format( "#{BSZK_121012_19}", gemName, GemMainLevel, GemMainLevel, g_TipsKinds[GemMainIndex])
				PushDebugMessage(szShow)
				return
			end

			--có th¬ hþp thành, v§y bö vào ði mông h°ng phäi không
			if Gemzhuoke_AssistID ~= -1 then
				Gemzhuoke_AssistABT:SetActionItem(-1)
				LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_AssistID,0)
				Gemzhuoke_AssistID = -1
			end
			
			if theAction:GetID() ~= 0 then
				Gemzhuoke_AssistABT:SetActionItem(theAction:GetID())
				LifeAbility:Lock_Packet_ItemByID(GemCarryID,1)
				Gemzhuoke_AssistID = GemCarryID
			end

			Gemzhuoke_LightZhuoKeBTN()


		--m£t khác bäo thÕch
		else
			PushDebugMessage( "#{BSZK_121012_23}" )--?????????
			return
		end

	else 
		
		--phi bäo thÕch loÕi ån kh¾p
		local itemID = PlayerPackage:GetItemTableIndex(pos_packet)
		--không phäi nhu c¥u v§t ph¦m. . . .
		if itemID ~= g_ZhuoKeFu[1] and itemID ~= g_ZhuoKeFu[2] then
			PushDebugMessage( "#{BSZK_121012_23}" )--?????????
			return
		end

		--ð±i m¾i ActionButton. . . .
		if Gemzhuoke_MaterPos ~= -1 then
			Gemzhuoke_MaterABT:SetActionItem(-1)
			LifeAbility:Lock_Packet_Item(Gemzhuoke_MaterPos, 0)
			Gemzhuoke_MaterPos = -1
		end
			
		Gemzhuoke_MaterABT:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(Gemzhuoke_MaterPos,1)
		Gemzhuoke_MaterPos = pos_packet	

		Gemzhuoke_MaterID = itemID

		Gemzhuoke_LightZhuoKeBTN()


	end

end

function Gemzhuoke_OnShow()

end

function Gemzhuoke_OK_Clicked()
	
	if Gemzhuoke_MainID == -1 then
		return
	end
	
	--ki¬m tra ðo lß¶ng
	local nGemCount = PlayerPackage:Lua_GetUnLockItemCount(Gemzhuoke_AssistID)
	local nAssistGemCount, nProductID = PlayerPackage:GetDoubleGemInfo(Gemzhuoke_MainID, Gemzhuoke_AssistID)
	if nAssistGemCount <= 0 or nGemCount < nAssistGemCount then
		return
	end

	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then			
		return
	end
	
	-- phán ðoán hay không Vi an toàn th¶i gian
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	
	--ti­n s±
	-- ki¬m tra trên ngß¶i ti«n tài hay không cûng ðü
	local selfMoney = Player:GetData( "MONEY" ) + Player:GetData( "MONEY_JZ" )
	if selfMoney < g_NeedMoney then
		PushDebugMessage( "#{BSZK_121012_25}" )
		return
	end
	
	--buµc ð¸nh cùng phü
	local Bind = Gemzhuoke_GetBindStatus()

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnDoubleGemzhuoke")
		Set_XSCRIPT_ScriptID(290205)
		Set_XSCRIPT_Parameter(0,Gemzhuoke_MainID)
		Set_XSCRIPT_Parameter(1,Gemzhuoke_AssistID)
		Set_XSCRIPT_Parameter(2,Gemzhuoke_MaterPos)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()

end

function Gemzhuoke_GetGemLevel(nSN)
	
	if nSN < 0 then
		return 0
	end

	local nLevel = math.floor(math.mod(nSN,10000000) / 100000)
	return nLevel

end

function Gemzhuoke_GetGemIndex(nSN)
	
	if nSN < 0 then
		return 0
	end

	local nIndex = math.mod(nSN,1000)
	return nIndex

end

function Gemzhuoke_GetBindStatus()
	
	if Gemzhuoke_MainID ~= -1 then
		local nBindGemCount = PlayerPackage:Lua_GetUnLockBindItemCount(Gemzhuoke_MainID)
		if nBindGemCount > 0 then
			return 1
		end
	end
	
	if Gemzhuoke_AssistID ~= -1 then
		local nBindGemCount = PlayerPackage:Lua_GetUnLockBindItemCount(Gemzhuoke_AssistID)
		if nBindGemCount > 0 then
			return 1
		end
	end
	
	if Gemzhuoke_MaterPos ~= -1 then
		local Bind = GetItemBindStatus(Gemzhuoke_MaterPos)
		if Bind == 1 then
			return 1
		end
	end

	return 0
end

function Gemzhuoke_OnHiden()
	Gemzhuoke_Clear(1)
	Gemzhuoke_StopCareObject()
	this:Hide()
end

function Gemzhuoke_Resume_RBClick(nIdx)
	
	
	if nIdx == nil then
		return
	end
	
	if nIdx == 0 then	--???
		
		Gemzhuoke_Clear(0)
		
	elseif nIdx == 1 then	--???
		
		--phó bäo thÕch  b¡t t¾i th¶i ði¬m con thanh Không  phó bäo thÕch cùng phù
		if Gemzhuoke_AssistID ~= -1 then
			LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_AssistID,0)
			Gemzhuoke_AssistID = -1
		end
		
		Gemzhuoke_AssistABT:SetActionItem(-1)
		Gemzhuoke_ProductABT:SetActionItem(-1)

		Gemzhuoke_OK:Disable()
		
	elseif nIdx == 2 then	--???
	
		if Gemzhuoke_MaterPos ~= -1 then
			LifeAbility:Lock_Packet_Item(Gemzhuoke_MaterPos,0)
			Gemzhuoke_MaterABT:SetActionItem(-1)
			Gemzhuoke_MaterPos = -1
		end
		Gemzhuoke_OK:Disable()
	end
end

function Gemzhuoke_LightZhuoKeBTN()
	
	if Gemzhuoke_MainID == -1 then
		return
	end
	
	if Gemzhuoke_AssistID == -1 then
		return
	end
	
	local nAssistGemCount, nProductID = PlayerPackage:GetDoubleGemInfo(Gemzhuoke_MainID, Gemzhuoke_AssistID)
	
	--bi¬u hi®n sän xu¤t v§t
	if 	Gemzhuoke_ProductID == -1 then
		local ProductAction = DataPool:CreateActionItemForShow(nProductID,1)
		if ProductAction and ProductAction:GetID() ~= 0 then
			Gemzhuoke_ProductABT:SetActionItem(ProductAction:GetID())
			Gemzhuoke_ProductID = nProductID
		else
			Gemzhuoke_ProductABT:SetActionItem(-1)
			Gemzhuoke_ProductID = -1
		end
	end
	
	local nGemCount = PlayerPackage:Lua_GetUnLockItemCount(Gemzhuoke_AssistID)
	if nAssistGemCount <= 0 then
		return
	end

	if nGemCount < nAssistGemCount then
		return
	end	
	
	if Gemzhuoke_MaterPos == -1 then
		return
	end

	Gemzhuoke_OK:Enable()

end

function Gemzhuoke_ShowMoneyInfo()
	--thiªt trí s· nhu ti­n s±. . . .
	Gemzhuoke_DemandMoney:SetProperty("MoneyNumber", tostring(g_NeedMoney))
	Gemzhuoke_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	Gemzhuoke_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
end

function Gemzhuoke_RefreshItem()
	
	Gemzhuoke_OK:Disable()
	
	if Gemzhuoke_MainID ~= -1 then
		
		Gemzhuoke_MainABT:SetActionItem(-1)
		LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_MainID,0)
	
		local nMainGemCount = PlayerPackage:Lua_GetUnLockItemCount(Gemzhuoke_MainID)
		
		if nMainGemCount > 0 then
		
			DataPool:Lua_GemZhuoKeLayedItem_Update(Gemzhuoke_MainID,0)

			local layedGemItem = EnumAction(g_DummyMainGemLayed, "Gem_Layed")
			if layedGemItem:GetID() ~= 0 then
				Gemzhuoke_MainABT:SetActionItem(layedGemItem:GetID())
				LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_MainID,1)
			end
			
			if Gemzhuoke_AssistID ~= 1 then
				Gemzhuoke_AssistABT:SetActionItem(-1)
				LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_AssistID,0)
				
				local nAssistGemCount = PlayerPackage:Lua_GetUnLockItemCount(Gemzhuoke_AssistID)
				
				if nAssistGemCount > 0 then
					
					DataPool:Lua_GemZhuoKeLayedItem_Update(Gemzhuoke_AssistID,1)
					
					local layedAssistGemItem = EnumAction(g_DummySubGemLayed, "Gem_Layed")
					if layedAssistGemItem:GetID() ~= 0 then
						Gemzhuoke_AssistABT:SetActionItem(layedAssistGemItem:GetID())
						LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_AssistID,1)
					end
					
					g_ShowBind = 0
				else
					Gemzhuoke_AssistABT:SetActionItem(-1)
					Gemzhuoke_AssistID = -1
					
					Gemzhuoke_ProductABT:SetActionItem(-1)
					Gemzhuoke_ProductID = -1

					Gemzhuoke_OK:Disable()
					g_ShowBind = 0
				end
			else
				
				Gemzhuoke_AssistABT:SetActionItem(-1)
				
				Gemzhuoke_ProductABT:SetActionItem(-1)
				Gemzhuoke_ProductID = -1

				Gemzhuoke_OK:Disable()
				g_ShowBind = 0
		
			end
		
		else
			Gemzhuoke_MainABT:SetActionItem(-1)
			Gemzhuoke_MainID = -1
			
			Gemzhuoke_AssistABT:SetActionItem(-1)
			if Gemzhuoke_AssistID ~= -1 then
				LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_AssistID,0)			
			end
			Gemzhuoke_AssistID = -1
			
			Gemzhuoke_ProductABT:SetActionItem(-1)
			Gemzhuoke_ProductID = -1

			Gemzhuoke_OK:Disable()
			g_ShowBind = 0
		end
		
	else	

		Gemzhuoke_MainABT:SetActionItem(-1)
		Gemzhuoke_MainID = -1
		
		Gemzhuoke_AssistABT:SetActionItem(-1)
		if Gemzhuoke_AssistID ~= -1 then
			LifeAbility:Lock_Packet_ItemByID(Gemzhuoke_AssistID,0)			
		end
		Gemzhuoke_AssistID = -1
		
		Gemzhuoke_ProductABT:SetActionItem(-1)
		Gemzhuoke_ProductID = -1

		Gemzhuoke_OK:Disable()
		g_ShowBind = 0
		
	end
	
	if Gemzhuoke_MaterPos ~= -1 then
		
		Gemzhuoke_MaterABT:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(Gemzhuoke_MaterPos, 0)
		
		local itemID = PlayerPackage:GetItemTableIndex(Gemzhuoke_MaterPos)
		--không phäi nhu c¥u v§t ph¦m. . . .
		if itemID ~= g_ZhuoKeFu[1] and itemID ~= g_ZhuoKeFu[2] then
			Gemzhuoke_MaterPos = -1
		else
	
			local theAction = EnumAction(Gemzhuoke_MaterPos, "packageitem")
			if theAction:GetID() ~= 0 then
				Gemzhuoke_MaterABT:SetActionItem(theAction:GetID())
				LifeAbility:Lock_Packet_Item(Gemzhuoke_MaterPos,1)
			else
				Gemzhuoke_MaterPos = -1
			end
		end
	
	else	
		Gemzhuoke_MaterABT:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(Gemzhuoke_MaterPos, 0)	
	end
	
	Gemzhuoke_LightZhuoKeBTN()

end

function Gemzhuoke_Frame_On_ResetPos()
	Gemzhuoke_Frame:SetProperty("UnifiedPosition", g_Gemzhuoke_Frame_UnifiedPosition)
end

--TABm£t biên c¡t
function Gemzhuoke_ChangeTabIndex( nIndex )
	
	
	local nUI = 0
	if 1 == nIndex then
		nUI = 23
	elseif 2 == nIndex then
		nUI = 112236
	elseif 3 == nIndex then
		nUI = 112237
	elseif 4 == nIndex then
		return 0
	elseif 5 == nIndex then
		nUI = 201210121
	elseif 6 == nIndex then
		nUI = 201408140
	end
	PushEvent("UI_COMMAND", nUI)
end

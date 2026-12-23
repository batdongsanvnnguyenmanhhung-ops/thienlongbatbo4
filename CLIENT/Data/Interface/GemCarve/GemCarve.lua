
local MAX_OBJ_DISTANCE = 3.0;

local g_GemItemPos = -1;
local g_GemItemID = -1;
local g_NeedItemPos = -1;
local g_NeedItemID = -1;
local g_NeedMoney = 0;
local g_RightGem = 0;
local EB_BINDED = 1;				-- ????

local g_LastGemItemID = -1;
local g_LastNeedItemID = -1;

local ObjCaredIDID = -1;
local g_GemCarve_YuanBaoPay = 1

local g_GemCarve_Frame_UnifiedPosition;

function GemCarve_PreLoad()

	this:RegisterEvent("UPDATE_GEMCARVE",false);--??????
	this:RegisterEvent("UI_COMMAND",true);
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false); --????
	this:RegisterEvent("MONEY_CHANGE",false); --???
	this:RegisterEvent("RESUME_ENCHASE_GEM",false) --???UI??????????????
	this:RegisterEvent("MONEYJZ_CHANGE",false)		--???? Vega
	this:RegisterEvent("BUY_ITEM",false)				--?????????
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function GemCarve_OnLoad()
    g_GemCarve_Frame_UnifiedPosition=GemCarve_Frame:GetProperty("UnifiedPosition");
    g_GemCarve_YuanBaoPay = 1;
end

function GemCarve_OnEvent(event)
	--Tá Khai m£t biên
	if ( event == "UI_COMMAND" and tonumber(arg0) == 112236) then
			--b¡t ð¥u quan tâm NPC
			--trùng trí m£t biên
			GemCarve_Clear()
			local GemUnionPos = Variable:GetVariable("GemUnionPos");
			if(GemUnionPos ~= nil) then
			  GemCarve_Frame:SetProperty("UnifiedPosition", GemUnionPos);
			end
			GemCarve_FenYe2:SetCheck(1)--??
			if g_GemCarve_YuanBaoPay == 1 or g_GemCarve_YuanBaoPay == 0 then
				GemCarve_YuanBaoPay:SetCheck(g_GemCarve_YuanBaoPay) --??????
			end
			GemCarve_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
			GemCarve_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
			this:Show();
	--quan tâm NPC
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then

		if(tonumber(arg0) ~= ObjCaredID) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			GemCarve_Close()
		end

	--tay nãi v§t ph¦m thay ð±i khi (khai cØa s± m¾i tß½ng Ñng)
	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() ) then 

		if( arg0~= nil and -1 == tonumber(arg0)) then
			return;
		end

		if ( g_GemItemPos == tonumber(arg0) ) then
			GemCarve_Update( 1, g_GemItemPos )
			--rõ ràng ActionButton bäo thÕch tin tÑc thanh Không
			--Resume_Equip_GemCarve(1)
		end

		if ( g_NeedItemPos == tonumber(arg0) ) then
			GemCarve_Update( 2, g_NeedItemPos )
			--rõ ràng ActionButton s¨ tÕo hình tín phù tÑc  thanh Không
			--Resume_Equip_GemCarve(2)
		end

	elseif( event == "UPDATE_GEMCARVE") then

		--0: 1  bäo thÕch, 2 tÕo hình phù  		1: Nh§n ðßþc ch², n½i l÷ v¸ trí hß¾ng dçn tra cÑu
		if arg0 == nil or arg1 == nil then
			return
		end

		GemCarve_Update(tonumber(arg0),tonumber(arg1));
		
	elseif event == "UI_COMMAND" and tonumber( arg0 ) == 80011701 and this:IsVisible() then	-- ???????????
		local nBagPos = Get_XParam_INT( 1 );
		GemCarve_Update(2,tonumber(nBagPos));	
	elseif event == "BUY_ITEM" and this:IsVisible() then	--?????????
		local itemId = tonumber(arg1)
		if g_NeedItemID == itemId then
			GemCarve_Update(2,tonumber(PlayerPackage:GetBagPosByItemIndex(itemId)));	
		end
	
	elseif( event == "MONEY_CHANGE" or event =="MONEYJZ_CHANGE") then

		GemCarve_UserMoneyChanged();

	elseif ( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then --???UI??????????????

		if tonumber(arg0) == 41 then
			Resume_Equip_GemCarve(1)
		elseif tonumber(arg0) == 42 then
			Resume_Equip_GemCarve(2)
		end
		
	elseif (event == "ADJEST_UI_POS" ) then
		GemCarve_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		GemCarve_Frame_On_ResetPos()

	end

end

--=========================================================
--trùng trí m£t biên
--=========================================================
function GemCarve_Clear()

	if(g_GemItemPos ~= -1) then
		LifeAbility : Lock_Packet_Item(g_GemItemPos,0); --?????????????
	end
	if(g_NeedItemPos ~= -1) then
		LifeAbility : Lock_Packet_Item(g_NeedItemPos,0);
	end

	GemCarve_GemItem : SetActionItem(-1);
	GemCarve_NeedItem : SetActionItem(-1);
	GemCarve_ProductItem:SetActionItem(-1);

	GemCarve_NeedItem : SetToolTip("")
	GemCarve_Money : SetProperty("MoneyNumber", "")
	GemCarve_State: SetText("")
	
	g_GemItemPos = -1;
	g_GemItemID = -1;
	g_NeedItemPos = -1;
	g_NeedItemID = -1;
	g_NeedMoney = 0;
	g_RightGem = 0;
	g_LastGemItemID = -1;
    g_LastNeedItemID = -1;

	GemCarve_ProductItem:Hide();
	--GemCarve_Accept:Disable();

end

--=========================================================
--ð±i m¾i m£t biên
--=========================================================
function GemCarve_Update( pos_ui, pos_packet )

	local theAction = EnumAction(pos_packet, "packageitem");

	

	if pos_ui == 1 then

		if theAction:GetID() == 0 then
			return
		end

		--phäi là bäo thÕch. . . .
		local Item_Class = PlayerPackage : GetItemSubTableIndex(pos_packet,0)
		if Item_Class ~= 5 then
			PushDebugMessage("Chï có bäo thÕch tài khä b¸ tÕo hình")
			return
		end

		--bän ghi chép näy sinh cái m¾i ti«n. . . . Ngß¶i ch½i phóng t¾i s· nhu v§t ph¦m lan trung s· nhu v§t ph¦m tin tÑc. . . .
		local lastNeedItemPos = g_NeedItemPos
		local lastNeedItemID = g_NeedItemID

		--trùng trí m£t biên. . . .
		GemCarve_Clear();

		--ð±i m¾i ActionButton. . . .
		if g_GemItemPos ~= -1 then
			LifeAbility : Lock_Packet_Item(g_GemItemPos,0);
		end
		g_GemItemPos = pos_packet;
		LifeAbility : Lock_Packet_Item(g_GemItemPos,1);
		GemCarve_GemItem:SetActionItem(theAction:GetID());

		--thu hoÕch tÕo hình tin tÑc. . . .
		local GemItemID = PlayerPackage : GetItemTableIndex( pos_packet )
		g_GemItemID = GemItemID;
		local ProductID
		ProductID, g_NeedItemID, g_NeedMoney = GemCarve:GetGemCarveInfo( GemItemID )
		if -1 == ProductID then
			g_RightGem = 0
			GemCarve_State : SetText("ThØ bäo thÕch không th¬ b¸ tÕo hình.")
			return
		else
			g_RightGem = 1
		end

		--thiªt trí sän ph¦m ActionButton. . . .
		GemCarve_State : SetText("TÕo hình sau kªt quä:")
		GemCarve_ProductItem:Show()
		local ProductAction = GemCarve:UpdateProductAction( ProductID )
		if ProductAction and ProductAction:GetID() ~= 0 then
			GemCarve_ProductItem:SetActionItem(ProductAction:GetID());
		else
			GemCarve_ProductItem:SetActionItem(-1);
		end

		--thiªt trí s· nhu v§t ph¦m Tooltips. . . .
		GemCarve_NeedItem : SetToolTip("C¥n ð£t vào #{_ITEM"..g_NeedItemID.."}")

		--thiªt trí s· nhu ti­n s±. . . .
		GemCarve_Money : SetProperty("MoneyNumber", tostring(g_NeedMoney));
		
		--nªu l¥n này s· nhu v§t ph¦m cùng l¥n trß¾c gi¯ng nhau. . . . T¡c trñc tiªp ðem l¥n trß¾c s· nhu v§t ph¦m phóng t¾i s· nhu v§t ph¦m lan nµi. . . .
		if lastNeedItemID ~= -1 and lastNeedItemID == g_NeedItemID then
			GemCarve_Update( 2, lastNeedItemPos )
		end
		
		--nªu v§t ph¦m ð«u chính xác h½n næa ti­n cûng ðü li«n EnabletÕo hình cái nút. . . . N½i này không c¥n Tái lo l¡ng tÕo hình phù 
		local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")  --???? Vega
		if selfMoney >= g_NeedMoney then
			--GemCarve_Accept:Enable();
		end

	elseif pos_ui == 2 then

		if theAction:GetID() == 0 then
			return
		end

		if -1 == g_GemItemPos or g_RightGem == 0 then
			PushDebugMessage("Xin trß¾c ð¬ vào c¥n tÕo hình bäo thÕch")
			return
		end

		--không phäi nhu c¥u v§t ph¦m. . . .
		if PlayerPackage:GetItemTableIndex( pos_packet ) ~= g_NeedItemID then
			PushDebugMessage("— ðây chï có th¬ ð£t vào #{_ITEM"..g_NeedItemID.."}")
			return
		end

		--ð±i m¾i ActionButton. . . .
		if g_NeedItemPos ~= -1 then
			LifeAbility : Lock_Packet_Item(g_NeedItemPos,0);
		end
		g_NeedItemPos = pos_packet;
		LifeAbility : Lock_Packet_Item(g_NeedItemPos,1);
		GemCarve_NeedItem:SetActionItem(theAction:GetID());

		--nªu v§t ph¦m ð«u chính xác h½n næa ti­n cûng ðü li«n EnabletÕo hình cái nút. . . .
		--local selfMoney = Player: GetData("MONEY") + Player: GetData("MONEY_JZ")  --giao tØ thông døng  Vega
		--if selfMoney >= g_NeedMoney then
		--	GemCarve_Accept:Enable();
		--end

	end

end

--=========================================================
--rõ ràng ActionButton
--=========================================================
function Resume_Equip_GemCarve(nIndex)

	--bäo thÕch
	if(nIndex == 1) then
		GemCarve_Clear()
	--tÕo hình phù
	else
		if(g_NeedItemPos ~= -1) then
			LifeAbility : Lock_Packet_Item(g_NeedItemPos,0);
			GemCarve_NeedItem : SetActionItem(-1);
			g_NeedItemPos	= -1;
		end
		--GemCarve_Accept:Disable();
	end

end

--=========================================================
--xác ð¸nh  tÕo hình
--=========================================================
function GemCarve_Buttons_Clicked()

	-- if g_GemItemPos == -1 or g_RightGem == 0 then
	-- 	return
	-- end

	--if g_NeedItemPos == -1 then
	--	return
	--end
	
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ 2012. 6. 8-LIUBO
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then			
		return
	end
	-- phán ðoán hay không Vi an toàn th¶i gian 2012. 6. 8-LIUBO
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end
	
	if(g_LastGemItemID ~= g_GemItemID or g_LastNeedItemID ~= g_NeedItemID) then
	  g_LastGemItemID = g_GemItemID
	  g_LastNeedItemID = g_NeedItemID
	  --cån cÑ bäo thÕch hay không buµc ð¸nh cùng bäo thÕch tÕo hình phù hay không buµc ð¸nh, quyªt ð¸nh bö ði sau bäo thÕch hay không buµc ð¸nh
	  if (GetItemBindStatus(g_GemItemPos) == EB_BINDED or GetItemBindStatus(g_NeedItemPos) == EB_BINDED) then
	    ShowSystemInfo("INTERFACE_XML_GemCarve_7");
	    --LifeAbility:Carve_Confirm("OnGemCarve",800117,g_GemItemPos,g_NeedItemPos,2);
	  return
	  end
	end

	local itemcount = PlayerPackage:GetBagItemNum(g_GemItemPos)

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnGemCarve");
		Set_XSCRIPT_ScriptID(800117);
		Set_XSCRIPT_Parameter(0,g_GemItemPos);
		Set_XSCRIPT_Parameter(1,g_NeedItemPos);
		Set_XSCRIPT_Parameter(2,ObjCaredIDID);
		Set_XSCRIPT_Parameter(3, tonumber(GemCarve_YuanBaoPay:GetCheck()));
		Set_XSCRIPT_Parameter(4,itemcount);
		Set_XSCRIPT_ParamCount(5);
	Send_XSCRIPT();
	
	--GemCarve_Close()	--tt93366

end

--=========================================================
--ðóng cØa
--=========================================================
function GemCarve_Close()
	g_GemCarve_YuanBaoPay = GemCarve_YuanBaoPay:GetCheck();
	this:Hide();
	StopCareObject_GemCarve()
	GemCarve_Clear();
end

--=========================================================
--m£t biên che d¤u
--=========================================================
function GemCarve_OnHide()
	g_GemCarve_YuanBaoPay = GemCarve_YuanBaoPay:GetCheck();
	StopCareObject_GemCarve()
	GemCarve_Clear();
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_GemCarve()
	
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_GemCarve()

end

--=========================================================
--ngß¶i ch½i ti«n tài biªn hóa
--=========================================================
function GemCarve_UserMoneyChanged()

	local nMoney = Player:GetData("MONEY");
	local nJiaoZi = Player:GetData("MONEY_JZ");
	GemCarve_SelfMoney:SetProperty("MoneyNumber", tostring(nMoney));
	GemCarve_SelfJiaozi:SetProperty("MoneyNumber", tostring(nJiaoZi));
	local selfMoney = nMoney + nJiaoZi
	if g_NeedMoney ~= nil and selfMoney ~= nil then
		if selfMoney < g_NeedMoney then
			--GemCarve_Accept:Disable();
		else
			if g_GemItemPos ~= -1 and g_NeedItemPos ~= -1 then
				--GemCarve_Accept:Enable();
			end
		end
	end
end

function GemCarve_Frame_On_ResetPos()
  GemCarve_Frame:SetProperty("UnifiedPosition", g_GemCarve_Frame_UnifiedPosition);
end

--TABm£t biên c¡t
function GemCarve_ChangeTabIndex( nIndex )
	

	local nUI = 0
	if 1 == nIndex then
		nUI = 23
	elseif 2 == nIndex then
		return 0
	elseif 3 == nIndex then
		nUI = 112237
	elseif 4 == nIndex then
		nUI = 201210120
	elseif 5 == nIndex then
		nUI = 201210121
	elseif 6 == nIndex then
		nUI = 201408140
	end
	PushEvent("UI_COMMAND", nUI)
end

function GetCarve_Yuanbao_Click()
end
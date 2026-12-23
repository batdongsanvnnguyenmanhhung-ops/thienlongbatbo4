----***************************
----giäm kháng hình bäo thÕch chia lìa m£t biên
----***************************
local MAX_OBJ_DISTANCE = 3.0;

local g_GemItemPos = -1;
local g_GemItemID = -1;

local g_NeedMoney = 50000; --5J

local ObjCaredIDID = -1;


local g_Gemfenli_Frame_UnifiedPosition;
--chia lìa ðÕo cø
local g_fenlifuSTID={38000447, 38000448}--????????--?????????
local g_fenlifuID=-1
local g_fenlifuPos=-1

local g_ShowBind=0

local g_Gemfenli_YuanBaoPay = 1

function Gemfenli_PreLoad()

	this:RegisterEvent("UPDATE_DOUBLEGEM_FENLI");
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
	this:RegisterEvent("MONEY_CHANGE",false);
	this:RegisterEvent("RESUME_ENCHASE_GEM",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)		--???? Vega
	this:RegisterEvent("BUY_ITEM")				--?????????
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function Gemfenli_OnLoad()
    g_Gemfenli_Frame_UnifiedPosition=Gemfenli_Frame:GetProperty("UnifiedPosition");
    g_Gemfenli_YuanBaoPay = 1
end

function Gemfenli_OnEvent(event)

	if ( event == "UI_COMMAND" and tonumber(arg0) == 201210121 ) then

	
			Gemfenli_Clear()
			Gemfenli_UserMoneyChanged()
			local GemUnionPos = Variable:GetVariable("GemUnionPos");
			if(GemUnionPos ~= nil) then
			  Gemfenli_Frame:SetProperty("UnifiedPosition", GemUnionPos);
			end
			Gemfenli_FenYe5:SetCheck(1)
			if g_Gemfenli_YuanBaoPay == 1 or g_Gemfenli_YuanBaoPay == 0 then
				Gemfenli_YuanBaoPay:SetCheck(g_Gemfenli_YuanBaoPay)
			end
			this:Show();

	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then

		if(tonumber(arg0) ~= ObjCaredID) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			Gemfenli_Close()
		end

	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 ) and this:IsVisible() then

		if arg0 == nil or arg1 == nil then
			return
		end

		--arg0  là UIð® m¤y hàng ð½n v¸ trí
		--arg1  là tay nãi ô vuông
		Gemfenli_Update(tonumber(arg1));
		
	elseif event == "BUY_ITEM" and this:IsVisible() then	--?????????
		local itemId = tonumber(arg1)
		if itemId ==g_fenlifuSTID[1] or itemId ==g_fenlifuSTID[2] then
			Gemfenli_Update(3,tonumber(PlayerPackage:GetBagPosByItemIndex(itemId)));	
		end

	elseif( event == "MONEY_CHANGE" or event =="MONEYJZ_CHANGE") then

		Gemfenli_UserMoneyChanged();

	elseif ( event == "RESUME_ENCHASE_GEM" and this:IsVisible() ) then
		if( arg0~= nil and -1 == tonumber(arg0)) then
			return;
		end
		if tonumber(arg0) == 126 then
			Gemfenli_Resume_Equip(1)
		elseif tonumber(arg0) == 127 then
			Gemfenli_Resume_Equip(2)
		end
		
	elseif (event == "ADJEST_UI_POS" ) then
		Gemfenli_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Gemfenli_Frame_On_ResetPos()

	end

end

--=========================================================
--trùng trí m£t biên
--=========================================================
function Gemfenli_Clear()

	if(g_GemItemPos ~= -1) then
		LifeAbility : Lock_Packet_Item(g_GemItemPos,0);
	end

	Gemfenli_Object : SetActionItem(-1);
	
	g_GemItemPos = -1;
	g_GemItemID = -1;

	Gemfenli_info3:SetText("")
	if(g_fenlifuPos ~= -1) then
		LifeAbility : Lock_Packet_Item(g_fenlifuPos,0);
	end
	Gemfenli_Object2 : SetActionItem(-1);

	g_fenlifuPos = -1;
	g_fenlifuID = -1;

	Gemfenli_OK:Disable();
	g_ShowBind=0

end

--=========================================================
--ð±i m¾i m£t biên
--=========================================================
function Gemfenli_Update( pos_packet )

	local theAction = EnumAction(pos_packet, "packageitem");
	--1 hæu ki®n  ði¬m ðánh
	if theAction:GetID() == 0 then
		return
	end
	local itemID = PlayerPackage : GetItemTableIndex( pos_packet )
	if itemID >= 50000000 and itemID <= 50999999 then
		local bJianKangGem=0
		local Item_Class = PlayerPackage : GetItemSubTableIndex(pos_packet,0)
		--thu hoÕch Song thuµc tính bäo thÕch sách phân tin tÑc. . . .
		if Item_Class==5 then
			local GemType = PlayerPackage : GetItemSubTableIndex(pos_packet,2)
			local GemIndex = PlayerPackage : GetItemSubTableIndex(pos_packet,3)--?index
			if GemType==21 and GemIndex>100 then
				bJianKangGem=1
			end
		end
		if itemID~=g_fenlifuSTID[1] and itemID~=g_fenlifuSTID[2] and bJianKangGem==0 then
			PushDebugMessage("#{BSZK_121012_58}")--??????????????????????
			return
		end
		if bJianKangGem==1 then
			local nMainID, nAssistID, nAssistCount=PlayerPackage:GetDoubleGemInfobyID(itemID)
			if nMainID<=0 or nAssistID==nil or nAssistCount==nil then
				return
			end
			g_GemItemID = GemItemID;

			--ð±i m¾i ActionButton. . . .
			if g_GemItemPos ~= -1 then
				LifeAbility : Lock_Packet_Item(g_GemItemPos,0);
			end
			g_GemItemPos = pos_packet;
			LifeAbility : Lock_Packet_Item(g_GemItemPos,1);
			Gemfenli_Object:SetActionItem(theAction:GetID());
			--bi¬u hi®n nên v§t ph¦m
			local gemMainName = PlayerPackage:GetGemNamebyID( nMainID )
			local gemAssisName = PlayerPackage:GetGemNamebyID( nAssistID )
			local szShow=ScriptGlobal_Format( "#{BSZK_121012_35}", gemMainName, nAssistCount, gemAssisName)
			Gemfenli_info3:SetText(szShow)

			Gemfenli_LightfenliBtn()
		end
	elseif itemID~=g_fenlifuSTID[1] or itemID~=g_fenlifuSTID[2] then
		--Trác Kh¡c Phân Li Phù
		g_fenlifuID=itemID
		--ð±i m¾i ActionButton. . . .
		if g_fenlifuPos ~= -1 then
			LifeAbility : Lock_Packet_Item(g_fenlifuPos,0);
		end
		g_fenlifuPos = pos_packet;
		LifeAbility : Lock_Packet_Item(g_fenlifuPos,1);
		Gemfenli_Object2:SetActionItem(theAction:GetID());
		Gemfenli_LightfenliBtn()
	end
	

end

function Gemfenli_LightfenliBtn()
	if g_GemItemPos==-1 then
		return
	end
	Gemfenli_OK:Enable();
	g_ShowBind=0
end

--=========================================================
--rõ ràng ActionButton
--=========================================================
function Gemfenli_Resume_Equip(index)

	if index==1 then
		if(g_GemItemPos ~= -1) then
			LifeAbility : Lock_Packet_Item(g_GemItemPos,0);
		end
		Gemfenli_Object : SetActionItem(-1);
		g_GemItemPos = -1;
		g_GemItemID = -1;
		Gemfenli_info3:SetText("")
		Gemfenli_OK:Disable();
		g_ShowBind=0
	elseif index==2 then
		if(g_fenlifuPos ~= -1) then
			LifeAbility : Lock_Packet_Item(g_fenlifuPos,0);
		end
		Gemfenli_Object2 : SetActionItem(-1);
		g_fenlifuPos = -1;
		g_fenlifuID = -1;

		--Gemfenli_OK:Disable();
		g_ShowBind=0
	end

end

--=========================================================
--xác ð¸nh
--=========================================================
function Gemfenli_OK_Clicked()

	if g_GemItemPos == -1 then
		PushDebugMessage("#{BSZK_121012_37}")
		return
	end
	--if g_fenlifuPos == -1 then
	--	PushDebugMessage("#{BSZK_121012_57}")
	--	return
	--end

	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnDoubleGemfenli");
		Set_XSCRIPT_ScriptID(290205);
		Set_XSCRIPT_Parameter(0,g_GemItemPos);
		Set_XSCRIPT_Parameter(1,g_fenlifuPos);
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();

end

--=========================================================
--ðóng cØa
--=========================================================
function Gemfenli_Close_Click()
	Gemfenli_StopCareObject()
	Gemfenli_Clear();
	g_Gemfenli_YuanBaoPay = Gemfenli_YuanBaoPay:GetCheck();
	this:Hide();
end

function Gemfenli_OnHiden()
	Gemfenli_StopCareObject()
	Gemfenli_Clear();
	g_Gemfenli_YuanBaoPay = Gemfenli_YuanBaoPay:GetCheck();
	this:Hide();
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function Gemfenli_BeginCareObject()

end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function Gemfenli_StopCareObject()

end

--=========================================================
--ngß¶i ch½i ti«n tài biªn hóa
--=========================================================
function Gemfenli_UserMoneyChanged()
	--thiªt trí s· nhu ti­n s±. . . .
	Gemfenli_DemandMoney : SetProperty("MoneyNumber", tostring(g_NeedMoney));
	Gemfenli_SelfMoney: SetProperty("MoneyNumber", Player:GetData("MONEY"))
	Gemfenli_SelfJiaozi: SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
end

function Gemfenli_Frame_On_ResetPos()
  Gemfenli_Frame:SetProperty("UnifiedPosition", g_Gemfenli_Frame_UnifiedPosition);
end

--TABm£t biên c¡t
function Gemfenli_ChangeTabIndex( nIndex )

	
	
	local nUI = 0
	if 1 == nIndex then
		nUI = 23
	elseif 2 == nIndex then
		nUI = 112236
	elseif 3 == nIndex then
		nUI = 112237
	elseif 4 == nIndex then
		nUI = 201210120
	elseif 5 == nIndex then
		return 0
	elseif 6 == nIndex then
		nUI = 201408140
	end
	PushEvent("UI_COMMAND", nUI)
end

function Gemfenli_Yuanbao_Click()
end
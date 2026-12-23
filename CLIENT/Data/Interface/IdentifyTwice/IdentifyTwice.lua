--0  xem xét trang b¸ tß ch¤t
--1  mµt l¥n næa xem xét trang b¸ tß ch¤t
local Current = 0;
local Identify_Item = -1
local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;

local Tb_idx = 30008034;
local jingangcuo_id = 30008048;
local g_Object = -1;

local g_Identify_Frame_UnifiedPosition;

local g_IsIdentified =0
local g_EquipIdentify_Confirm =-1
local g_IdentifyComfirm = false

local g_NewItem = true

local g_Arrow_Hong = "set:UIIcons1 image:ZizhiHong";
local g_Arrow_Lv = "set:UIIcons1 image:ZizhiLv";

local g_IdentifyTwice_YuanBaoPay = 1

local g_ZiZhiName =
{
	[0] = "NgoÕi công tß ch¤t", --????
	[1] = "NgoÕi phòng tß ch¤t", --????
	[2] = "Nµi công tß ch¤t", --????
	[3] = "Nµi phòng tß ch¤t", --????
	[4] = "Thi¬m T¸ tß ch¤t", --??
	[5] = "M®nh Trung tß ch¤t", --??
}

function IdentifyTwice_PreLoad()

	this:RegisterEvent("UI_COMMAND")
--	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("UPDATE_IDENTIFY_TWICE")
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	this:RegisterEvent("EQUIP_ZIZHI_UPDATE_RECOIN")
	this:RegisterEvent("EQUIP_ZIZHI_RECOIN_CONFIRM_OK");
	this:RegisterEvent("IDENTIFYTWICEQUEST_CONFIRM_RET")

end

function IdentifyTwice_OnLoad()

	--g_Identify_Frame_UnifiedPosition=Identify_Frame:GetProperty("UnifiedPosition");
	g_IdentifyTwice_YuanBaoPay = 1;
end

function IdentifyTwice_OnEvent(event)

--Tá Khai m£t biên
	if (event == "UI_COMMAND" and tonumber(arg0) == 1122335555) then


		if this:IsVisible() then
			Identify_Close();
		end

		if g_IdentifyTwice_YuanBaoPay == 1 or g_IdentifyTwice_YuanBaoPay == 0 then
			IdentifyTwice_YuanBaoPay:SetCheck(g_IdentifyTwice_YuanBaoPay)
		end
		this:Show();
		objCared = -1
		local xx = Get_XParam_INT(0);
		objCared = DataPool : GetNPCIDByServerID(xx);

		if objCared == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«");
			return;
		end
		local playerMoney = Player:GetData("MONEY");
		IdentifyTwice_SelfMoney:SetProperty("MoneyNumber", playerMoney);
		IdentifyTwice_DemandJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
		BeginCareObject_Identify(objCared)
		IdentifyTwice_Clear(1)
		IdentifyTwice_UpDateTiXing()
		return
--ð¬ vào trang b¸
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		local playerMoney = Player:GetData("MONEY");
		IdentifyTwice_SelfMoney:SetProperty("MoneyNumber", playerMoney);
		IdentifyTwice_DemandJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
		if arg1~= nil then
			local nret = IdentifyTwice_Update(arg1)
			if(nret ~= 0) then
				IdentifyTwice_UpDateTiXing()
			end
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 1122335556 and this:IsVisible()) then
		IdentifyTwice_qualityInfo1:SetText(Get_XParam_STR(0))
--tha túm hüy bö ð¬ vào
	elseif( event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible() ) then

		local playerMoney = Player:GetData("MONEY");
		IdentifyTwice_SelfMoney:SetProperty("MoneyNumber", playerMoney);
		--zchw
		IdentifyTwice_DemandJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
		if(arg0~=nil and tonumber(arg0) == 166 ) then
			IdentifyTwice_Resume_Equip_Gem(1)
		end
--
	elseif ( event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible() ) then
		local playerMoney = Player:GetData("MONEY");
		IdentifyTwice_SelfMoney:SetProperty("MoneyNumber", playerMoney);
		--zchw
		IdentifyTwice_DemandJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
		if( arg0~= nil and -1 == tonumber(arg0)) then
			return;
		end

		if( arg0~= nil) then
			if(tonumber(arg0) and PlayerPackage:GetItemTableIndex(tonumber(arg0)) == Tb_idx) then
				if(PlayerPackage:IsLock(tonumber(arg0)) == 1) then
					--pushsñ ki®n xØ lý msgbox
					LifeAbility:CloseReIdentifyMsgBox();
					return;
				end
			end
			if tonumber(arg0) == Identify_Item then
				IdentifyTwice_Update(arg0)
			end
		end
	elseif (event == "MONEY_CHANGE_EX" and this:IsVisible()) then
		IdentifyTwice_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	--zchw
	elseif (event == "MONEYJZ_CHANGE_EX" and this:IsVisible()) then
		IdentifyTwice_DemandJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));

	elseif (event == "ADJEST_UI_POS" ) then
		Identify_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Identify_Frame_On_ResetPos()
--Tân tß ch¤t dñ lãm
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 1122335557 and this:IsVisible()) then
		
		--ð±i m¾i trùng khäi thuµc tính
		IdentifyTwice_UpDateRecoin()
		g_NewItem = false

		--l¥n thÑ hai xác nh§n
	elseif (event == "EQUIP_ZIZHI_RECOIN_CONFIRM_OK") then
		if tonumber(arg1) == 1 then
--		PushDebugMessage("arg0="..arg0)

			IdentifyTwice_Clear(1) --????????
			IdentifyTwice_Update(tonumber(arg0)) --?????~
			IdentifyTwice_UpDateTiXing()
		elseif tonumber(arg1) == 0 then
			IdentifyTwice_Clear(1)
			g_IdentifyTwice_YuanBaoPay = IdentifyTwice_YuanBaoPay:GetCheck();
			this:Hide()
		elseif tonumber(arg1) == 2 then
			IdentifyTwice_Clear(1) --????????
		end
	elseif(event == "IDENTIFYTWICEQUEST_CONFIRM_RET") then
		if(tonumber(arg0) == 1) then
			--thay tß ch¤t
			IdentifyTwice_SaveChange_Clicked()
		else
			--hüy bö

		end
	end


end

function IdentifyTwice_UpDateRecoin()

	local str =  Get_XParam_STR(0);

	IdentifyTwice_qualityInfo2:SetText(str)
	IdentifyTwice_Arrow1:SetProperty("Image","")
	IdentifyTwice_Arrow2:SetProperty("Image","")
	IdentifyTwice_Arrow3:SetProperty("Image","")
	local type1,value1,type2,value2 = "",0,"",0;
	value1  = Get_XParam_INT(0)
	value2  = Get_XParam_INT(1)

		if(value1 > 0) then
			IdentifyTwice_Arrow3:SetProperty("Image",g_Arrow_Lv)
		end
		if(value1 < 0) then
			IdentifyTwice_Arrow3:SetProperty("Image",g_Arrow_Hong)
		end
		if(value2 > 0) then
			IdentifyTwice_Arrow1:SetProperty("Image",g_Arrow_Lv)
		end
		if(value2 < 0) then
			IdentifyTwice_Arrow1:SetProperty("Image",g_Arrow_Hong)
		end
	-- else
		-- if(type1 ~= nil and type1 >= 0) then
			-- if(value1 > 0) then
				-- IdentifyTwice_Arrow2:SetProperty("Image",g_Arrow_Lv)
			-- end
			-- if(value1 < 0) then
				-- IdentifyTwice_Arrow2:SetProperty("Image",g_Arrow_Hong)
			-- end
		-- end
	-- end
	IdentifyTwice_OK:Enable()
	g_IsIdentified = 1
end

function IdentifyTwice_UpDateTiXing()
	IdentifyTwice_SearchMode:ResetList()
	local nCount = 0
	IdentifyTwice_SearchMode:ComboBoxAddItem("Không nh¡c nh·",nCount)
	nCount = nCount + 1
	-- if(Identify_Item ~= -1) then
		-- local type1,value1,type2,value2 = DataPool : GetEquipZiZhi(Identify_Item);
		-- if(type1 ~= nil and type1 >= 0) then
			-- local str = string. Format("cao h½n v¯n có%s", g_ZiZhiName[type1])
			-- IdentifyTwice_SearchMode:ComboBoxAddItem(str,nCount)
			-- nCount = nCount + 1
		-- end
		-- if(type2 ~= nil and type2 >= 0) then
			-- local str1 = string. Format(" cao h½n v¯n có%s", g_ZiZhiName[type2])
			-- IdentifyTwice_SearchMode:ComboBoxAddItem(str1,nCount)
			-- nCount = nCount + 1
		-- end
		-- if(nCount >= 3) then
			-- --local str2 = string. Format(" hai ngß¶i cùng l¾n h½n tß½ng ðß½ng v¯n có tß ch¤t nh¡c nh·")
			-- IdentifyTwice_SearchMode: ComboBoxAddItem("toàn bµ cao h½n tß½ng ðß½ng v¯n có tß ch¤t", nCount)
			-- nCount = nCount + 1
		-- end
	-- end
	IdentifyTwice_SearchMode:SetCurrentSelect(0)
end

function IdentifyTwice_IsMaxValue(item)
	if(item ~= nil and item ~= -1) then
		-- local type1,value1,type2,value2 = DataPool : GetEquipZiZhi(item)
		-- if(type1 ~= nil and type1 >= 0) then
			-- if(value1 < 60) then
				-- return 0
			-- end
		-- end
		-- if(type2 ~= nil and type2 >=0) then
			-- if(value2 < 60) then
				-- return 0
			-- end
		-- end
		-- if(type1 == nil and type2 == nil) then
			-- return 0
		-- end
		return 1
	end
	return 0
end

function IdentifyTwice_OnShown()
	IdentifyTwice_Clear();
end


function IdentifyTwice_Clear(cleanaction)

	g_IsIdentified = 0
	g_EquipIdentify_Confirm = -1
	IdentifyTwice_qualityInfo1:SetText("")
	IdentifyTwice_qualityInfo2:SetText("")
	IdentifyTwice_Arrow1:SetProperty("Image","")
	IdentifyTwice_Arrow2:SetProperty("Image","")
	IdentifyTwice_Arrow3:SetProperty("Image","")

	--EquipAttributeChange_CaiLiaoText:SetText("")
	IdentifyTwice_Try:Disable()
--	IdentifyTwice_Object2:SetProperty("Image","")
	IdentifyTwice_OK:Disable()
	if cleanaction == 1 then
		if Identify_Item ~= -1 then
			IdentifyTwice_Object1:SetActionItem(-1)
			IdentifyTwice_Object2:SetProperty("Image","")
			LifeAbility:Lock_Packet_Item(Identify_Item, 0)
			Identify_Item = -1
		end
	end
end

function IdentifyTwice_Update(Item_index)
	local index = tonumber(Item_index)
	local theAction = EnumAction(index, "packageitem");

	if theAction:GetID() ~= 0 then

			if Identify_Item ~= -1 and index ~= Identify_Item and  g_IsIdentified == 1  then

		--l¥n thÑ hai xác nh§n khuông
			IdentifyTwice_SendConfirm(Item_index,1)
		-- nªu Không cách nµi ðã có ð¯i Ñng v§t ph¦m, c¥n ðÕn mµt cái l¥n thÑ hai xác nh§n ……
			return 0

			end
			-- ki¬m tra ý ð° ð¬ vào chính là phü Vi trân thú trang b¸
			local PetEquipPoint = LifeAbility:Is_PetEquip(index)
			if PetEquipPoint ~= -1 then
					PushDebugMessage("#{ZSZB_0629_05}")
					return 0
			end


			local EquipPoint = LifeAbility : Get_Equip_Point(index)
			if EquipPoint == -1 or EquipPoint == 8 --[[r25: 9 Long Van / 10 Lenh bai allowed]]
			or PlayerPackage:IsBagItemKFS(index) ==1 then --?????
				if EquipPoint ~= -1 then
					PushDebugMessage("Không th¬ ð£t trang b¸ này vào")
					return 0
				end

			end


			local haveIndentify = LifeAbility:IsIndentify(index)
			if haveIndentify ~= 1 then
				PushDebugMessage("Các hÕ trang b¸ còn không có xem xét, xin trß¾c xem xét")
				return
			end
			IdentifyTwice_Clear(1)

			if Identify_Item ~= -1 then
				LifeAbility : Lock_Packet_Item(Identify_Item,0);
			end
			--pushsñ ki®n xØ lý msgbox
			LifeAbility:CloseReIdentifyMsgBox();
			IdentifyTwice_Object1:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(index,1);

			local icon =  tostring(LifeAbility : Get_Item_Icon_Name(index))
			IdentifyTwice_Object2:SetProperty("Image",icon)
			Identify_Item = index
			local Equip_Level = LifeAbility : Get_Equip_Level(index);
			local NeedMoney = Equip_Level * 20 + 50;
			Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("DoRefreshEquipZiZhi2");
				Set_XSCRIPT_ScriptID(809261);
				Set_XSCRIPT_Parameter(0,tonumber(arg1));
				Set_XSCRIPT_ParamCount(1);
			Send_XSCRIPT();
			IdentifyTwice_DemandMoney : SetProperty("MoneyNumber", tostring(NeedMoney));
			
			IdentifyTwice_Try:Enable()
			g_NewItem = true
	
			return 1
	else
			IdentifyTwice_Object1:SetActionItem(-1);
			IdentifyTwice_Object2:SetProperty("Image","")
			LifeAbility : Lock_Packet_Item(Identify_Item,0);
			Identify_Item = -1;
			--pushsñ ki®n xØ lý msgbox
			LifeAbility:CloseReIdentifyMsgBox();
			IdentifyTwice_qualityInfo1:SetText("")
			IdentifyTwice_qualityInfo2:SetText("")
			IdentifyTwice_Arrow1:SetProperty("Image","")
			IdentifyTwice_Arrow2:SetProperty("Image","")
			IdentifyTwice_Arrow3:SetProperty("Image","")
			return 1
	end
	return 0
end
local EB_FREE_BIND = 0;				-- ?????
local EB_BINDED = 1;				-- ????
local	EB_GETUP_BIND =2			-- ????
local	EB_EQUIP_BIND =3			-- ????
function IdentifyTwice_Buttons_Clicked()
		--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ 2012. 6. 11-LIUBO
		if CheckPhoneMibaoAndMinorPassword() ~= 1 then
			return
		end
		-- phán ðoán hay không Vi an toàn th¶i gian 2012. 6. 11-LIUBO
		if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
			PushDebugMessage("#{ZZCX_11119_15}")
			return
		end
	--không có ð¬ vào trang b¸
	if Identify_Item == -1 or PlayerPackage : GetItemTableIndex( Identify_Item ) == -1 then
		PushDebugMessage("#{ZZCX_11119_14}")
		return
	end







			-- if(0 ~= nMode and g_NewItem ~= true and g_IdentifyComfirm ~= true) then
				-- local bTip = false
				-- local type1,value1,type2,value2 = DataPool : GetEquipZiZhiCompare(Identify_Item);
				-- if(nMode == 1 and value1 ~= nil and value1 > 0 )then
					-- bTip = true
				-- end
				-- if(nMode == 2 and value2 ~= nil and value2 > 0) then
					-- bTip = true
				-- end
				-- if(nMode == 3 and value1 ~= nil and value1 > 0 and value2 ~= nil and value2 > 0) then
					-- bTip = true
				-- end
				-- if(bTip) then
					-- PushEvent("IDENTIFYTWICEQUEST_CONFIRM",Identify_Item)
					-- return
				-- end
			-- end



			local index,BindState = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(Tb_idx));
			local index2,BindState2 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(jingangcuo_id));
			if(index == -1 and index2 == -1)then
				--local str ="khuyªt thiªu #{_ITEM". . Tb_idx. . "}ho£c #{_ITEM". . Jingangcuo_id. . "}, ho£c là chúng nó b¸ thêm khóa. ";
				--PushDebugMessage(str);
				Clear_XSCRIPT();
					Set_XSCRIPT_Function_Name("FinishReAdjust");
					Set_XSCRIPT_ScriptID(809261);
					Set_XSCRIPT_Parameter(0,Identify_Item);
					Set_XSCRIPT_Parameter(1,IdentifyTwice_YuanBaoPay:GetCheck());
					Set_XSCRIPT_ParamCount(2);
				Send_XSCRIPT();
			
				return
			end
			if(BindState == EB_BINDED or BindState2 == EB_BINDED)then
				--nªu ðã buµc ð¸nh
				local tmp = PlayerPackage:GetItemBindStatusByIndex(Identify_Item);
				if(tmp == EB_BINDED)then
					Clear_XSCRIPT();
						Set_XSCRIPT_Function_Name("FinishReAdjust");
						Set_XSCRIPT_ScriptID(809261);
						Set_XSCRIPT_Parameter(0,Identify_Item);
					Set_XSCRIPT_Parameter(1,IdentifyTwice_YuanBaoPay:GetCheck());
					Set_XSCRIPT_ParamCount(2);
					Send_XSCRIPT();
		
				else
					PlayerPackage:OpenReIdentifyMsgBox(tonumber(Identify_Item));
				end
			else
				Clear_XSCRIPT();
					Set_XSCRIPT_Function_Name("FinishReAdjust");
					Set_XSCRIPT_ScriptID(809261);
					Set_XSCRIPT_Parameter(0,Identify_Item);
					Set_XSCRIPT_Parameter(1,IdentifyTwice_YuanBaoPay:GetCheck());
					Set_XSCRIPT_ParamCount(2);
				Send_XSCRIPT();
			end
end

function IdentifyTwice_Close()
	--ðóng cØa ti«n cûng mu¯n ðªn cái l¥n thÑ hai xác nh§n


	IdentifyTwice_Clear(1)
	g_IdentifyTwice_YuanBaoPay = IdentifyTwice_YuanBaoPay:GetCheck();
	this:Hide()
end



function IdentifyTwice_OnHiden()
	g_IdentifyTwice_YuanBaoPay = IdentifyTwice_YuanBaoPay:GetCheck();
	StopCareObject_Identify(objCared)
	IdentifyTwice_Clear(1)
	return
end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_Identify(objCaredId)

	g_Object = objCaredId;

	this:CareObject(g_Object, 1, "Identify");

end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_Identify(objCaredId)
	this:CareObject(objCaredId, 0, "Identify");
	g_Object = -1;

end

function IdentifyTwice_Resume_Equip_Gem(nIndex)

	if( this:IsVisible() ) then
		if nIndex == 1 then
			if Identify_Item ~= -1 and g_IsIdentified == 1  then
				IdentifyTwice_SendConfirm(nIndex,2)
				return
			end
			if(Identify_Item ~= -1) then
				LifeAbility : Lock_Packet_Item(Identify_Item,0);
				IdentifyTwice_Object1 : SetActionItem(-1);
				IdentifyTwice_Object2:SetProperty("Image","")
				Identify_Item	= -1;
				IdentifyTwice_DemandMoney : SetProperty("MoneyNumber", 0);
				--pushsñ ki®n xØ lý msgbox
				LifeAbility:CloseReIdentifyMsgBox();
				IdentifyTwice_qualityInfo1:SetText("")
				IdentifyTwice_qualityInfo2:SetText("")
				IdentifyTwice_Arrow1:SetProperty("Image","")
				IdentifyTwice_Arrow2:SetProperty("Image","")
				IdentifyTwice_Arrow3:SetProperty("Image","")
				IdentifyTwice_Try:Disable()
			end
			IdentifyTwice_UpDateTiXing()
		end
	end

end

function Identify_Frame_On_ResetPos()
--  Identify_Frame:SetProperty("UnifiedPosition", g_Identify_Frame_UnifiedPosition);
end


function IdentifyTwice_SaveChange_Clicked()

	if g_IsIdentified ==1 then

 		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("DoRefreshEquipZiZhi");
			Set_XSCRIPT_ScriptID(809261);
			Set_XSCRIPT_Parameter(0,Identify_Item);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	end

		--thiªt trí trùng ti¬n trÕng thái
	g_IsIdentified =0

	IdentifyTwice_Clear(0)
	IdentifyTwice_Try:Enable()
	-- IdentifyTwice_Update(Identify_Item)
end

--l¥n thÑ hai xác nh§n
--gæi ði l¥n thÑ hai xác nh§n
function IdentifyTwice_SendConfirm(nIndex,keepopen)
	PushEvent("EQUIP_ZIZHI_RECOIN_CONFIRM",tostring(nIndex),tostring(keepopen))
end

--02/12/2026: Giam dinh toi da bang KNB (nut rieng) - may chu tu giam dinh lai lien tuc, moi lan tru gia 1 Kim Cuong Sa o tiem KNB,
--dung khi co dong 60% / het KNB / 1000 lan; ket qua hien ben phai, bam Doi tu chat moi ap.
function IdentifyTwice_Max_Clicked()
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZZCX_11119_15}")
		return
	end
	if Identify_Item == -1 or PlayerPackage : GetItemTableIndex( Identify_Item ) == -1 then
		PushDebugMessage("#{ZZCX_11119_14}")
		return
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("FinishReAdjustMax");
		Set_XSCRIPT_ScriptID(809261);
		Set_XSCRIPT_Parameter(0,Identify_Item);
		Set_XSCRIPT_ParamCount(1);
	Send_XSCRIPT();
end

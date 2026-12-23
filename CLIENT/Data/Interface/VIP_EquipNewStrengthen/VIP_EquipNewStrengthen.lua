--2015 VIP tùy thân di công nång  By YuanPeiLong
local Enchange_Item1 = -1;
local Enchange_Item2 = -1;
--local g_Object = -1;
local g_check01 = -1;--??????
local g_check02 = -1;--??????
local g_check03 = -1;--??????

local EB_FREE_BIND = 0;				-- ?????
local EB_BINDED = 1;				-- ????
local	EB_GETUP_BIND =2			-- ????
local	EB_EQUIP_BIND =3			-- ????
local g_boxpos = 0
local g_EquipName = {
	[0]		="Vû khí",
	[1]		="Mão",
	[2]		="Y Phøc",
	[3]		="Hµ Thü",
	[4]		="Hài"  ,
	[5]		="Yêu Ðai",
	[6]		="Gi¾i Chï",
	[7]	    ="HÕng Liên",
	[8]		="KÜ th×a",
	[9]		="Túi",
	[10]	="Tß½ng cách",
	[11]	="Gi¾i Chï",
	[12]	="Hµ Phù",
	[13]    ="Hµ Phù",
	[14]	="Hµ Uy¬n",
	[15]    ="Hµ Kiên",
	[16]	="Th¶i Trang",
	[17]  ="Ám Khí",
	[18]  ="Võ H°n",
	[19]  ="Long Vån",
	[20]  ="L®nh Bài",
	[21]	="Hào Hi®p „n",
	[22]	="",
	[23]	="#{XWXT_230825_01}",
	}


local g_VIP_EquipNewStrengthen_Frame_UnifiedPosition;

function VIP_EquipNewStrengthen_PreLoad()

	this:RegisterEvent("UI_COMMAND")

	this:RegisterEvent("PUT_NEW_STENGTHEN_ITEM")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)
	this:RegisterEvent("TAKE_STENGTHEN_ITEM")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)--TT:192064
end

function VIP_EquipNewStrengthen_OnLoad()

	g_VIP_EquipNewStrengthen_Frame_UnifiedPosition=VIP_EquipNewStrengthen_Frame:GetProperty("UnifiedPosition");
end

function VIP_EquipNewStrengthen_OnEvent(event)
	if ( event == "UI_COMMAND" ) and  tonumber(arg0) == 98760002 then	--???? then
		
			VIP_EquipNewStrengthen_Clear(0);
			
			-- local xx = Get_XParam_INT(0);
			-- if tonumber(xx) == -1 then
				-- --return
			-- end
			-- objCared = -1
			-- objCared = DataPool : GetNPCIDByServerID(xx);
			-- if tonumber(objCared)==nil or  tonumber(objCared)== -1 then
				-- PushDebugMessage("servertruy®n t¾i s¯ li®u có v¤n ð«. ");
				-- --return;
			-- end
			
			local GemUnionPos = Variable:GetVariable("2014SuiShenUnionPos");
			if(GemUnionPos ~= nil) then
				VIP_EquipNewStrengthen_Frame:SetProperty("UnifiedPosition", GemUnionPos);
			end
			VIP_EquipNewStrengthen_FenYe2:SetCheck(1)

			this:Show();
			--VIP_EquipNewStrengthen_BeginCareObject(objCared);
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	elseif ( event == "UI_COMMAND" and  tonumber(arg0) == 201107281 and this:IsVisible() ) then
		--ð±i m¾i cØa s± thßþng trang b¸
		VIP_EquipNewStrengthen_Update(0, tonumber(arg1));

		local playerMoney = Player:GetData("MONEY");
		VIP_EquipNewStrengthen_SelfMoney:SetProperty("MoneyNumber", playerMoney);
		VIP_EquipNewStrengthen_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ")); --zchw

	elseif	( event == "PACKAGE_ITEM_CHANGED" ) then
		if (tonumber(Enchange_Item1) == tonumber(arg0)) then
			--VIP_EquipNewStrengthen_Update(0,arg0);
			VIP_EquipNewStrengthen_Clear(0);
		end
		if (tonumber(Enchange_Item2) == tonumber(arg0)) then
			--VIP_EquipNewStrengthen_Update(1,arg0);
			VIP_EquipNewStrengthen_Clear(1);
		end
	elseif (event == "TAKE_STENGTHEN_ITEM" and this:IsVisible()) then
		if arg0 == "I12" then		--????,?????????
			VIP_EquipNewStrengthen_Clear(0)
		elseif arg0 == "I13" then		--????,???????
			VIP_EquipNewStrengthen_Clear(1)
		end
	elseif (event == "ADJEST_UI_POS" ) then
		VIP_EquipNewStrengthen_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		VIP_EquipNewStrengthen_Frame_On_ResetPos()
	elseif	( event == "MONEY_CHANGE_EX" ) then
		VIP_EquipNewStrengthen_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif (event == "MONEYJZ_CHANGE_EX") then
		VIP_EquipNewStrengthen_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
	end
end

-- function VIP_EquipNewStrengthen_BeginCareObject(objCared)
	-- g_Object = objCared;
	-- this:CareObject(tonumber(g_Object), 1, "VIP_EquipNewStrengthen");
-- end

function VIP_EquipNewStrengthen_Update(boxpos,Item_index)

	--nguyên trang b¸ kh¦u, b·i vì nêu lên không gi¯ng v¾i, cho nên cùng v¾i møc tiêu trang b¸ kh¦u tách ra phán ðoán
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ

	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end

	--các hÕ muµi  li«n cho ngß½i này loÕn tao nêu lên thêm Nnhi«u phán ðoán, não tàn bày ra
	--li«n nhß v§y cái ð½n giän công nång phán ðoán, viªt 10 trang bày ra án, còn m²i bß¾c nêu lên cûng không l¤y mµt, còn nói cái gì viªt ðÑng lên r¤t ð½n giän
	--li«n ¤n án tØ lý t×ng bß¾c mµt chút, ta xem xem này k¸ch bän g¯c r¯t cuµc có th¬ viªt nhi«u ít phán ðoán

	local i_index = tonumber(Item_index)
	local theAction = EnumAction(i_index, "packageitem");
	local msg = ""

	if tonumber(Enchange_Item1) == -1 then
		-- phán ðoán bên trái Ðích
		local EquipPoint = LifeAbility : Get_Equip_Point(i_index)
		if EquipPoint == -1 then	--??????,?????????????
			return
		end
		if EquipPoint == 8 or EquipPoint == 9 or EquipPoint == 10 or EquipPoint == 22 or EquipPoint > 23 then
				--PushDebugMessage("#{ZBQH_130521_10}")	--không phäi trang b¸
				return
		end

		if PlayerPackage:IsBagItemKFS(i_index) ==1 then  --?????
			PushDebugMessage("#{ZBQH_130521_11}")
			return
		end
		
		--tôn môn trang b¸ tÕm th¶i ðóng cØa
		if EquipPoint == 23 then
			PushDebugMessage("#{XWXT_230825_28}")
			return
		end
		
		-- C¤p 15 th¥n khí không th¬ kh¡c minh  by lishilong 2016-9-19 
		local nitemTableIndex = PlayerPackage : GetItemTableIndex( i_index )
		if nil == nitemTableIndex then
			return
		end
				
		if 10300422 == nitemTableIndex or 10302448 == nitemTableIndex or 
			10304426 == nitemTableIndex or 10305444 == nitemTableIndex or 10316042 == nitemTableIndex or
			10306042 == nitemTableIndex or 10307042 == nitemTableIndex or 10308042 == nitemTableIndex then
			PushDebugMessage("#{XSQSJ_160812_31}")
			return
		end

		local curlevel = LifeAbility:Get_Equip_CurStrengthLevel(i_index);
		if tonumber(curlevel) <= 0 then
			PushDebugMessage("#{ZBQH_130521_12}")
			return
		end
		if PlayerPackage:IsLock(i_index) == 1 then
			PushDebugMessage("#{ZBQH_130521_13}");
			return
		end

		VIP_EquipNewStrengthen_Clear(0)
		local curlevel = LifeAbility:Get_Equip_CurStrengthLevel(i_index)
		VIP_EquipNewStrengthen_Info4:SetText(""..tonumber(curlevel));
		if tonumber(Enchange_Item1) ~= -1 then
			LifeAbility : Lock_Packet_Item(Enchange_Item1,0);
		end

		VIP_EquipNewStrengthen_Object1:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(i_index,1);
		Enchange_Item1 = i_index
	end

	if tonumber(Enchange_Item1) >= 0 and Enchange_Item2 == -1 then
		--phán ðoán bên phäi Ðích
		local EquipPoint2 = LifeAbility : Get_Equip_Point(i_index)
		if EquipPoint2 == -1 then	--??????,?????????????
			return
		end
		if EquipPoint2 == 8 or EquipPoint2 == 9 or EquipPoint2 == 10 or EquipPoint2 == 22 or EquipPoint2 > 23 then
				PushDebugMessage("#{ZBQH_130521_14}")	--???? ?????????
				return
		end

		if PlayerPackage:IsBagItemKFS(i_index) ==1 then  --?????
			PushDebugMessage("#{ZBQH_130521_15}")
			return
		end
		
		--tôn môn trang b¸ tÕm th¶i ðóng cØa
		if EquipPoint2 == 23 then
			PushDebugMessage("#{XWXT_230825_28}")
			return
		end
		
		-- C¤p 15 th¥n khí không th¬ kh¡c minh  by lishilong 2016-9-19 
		local nitemTableIndex = PlayerPackage : GetItemTableIndex( i_index )
		if nil == nitemTableIndex then
			return
		end
				
		if 10300422 == nitemTableIndex or 10302448 == nitemTableIndex or 
			10304426 == nitemTableIndex or 10305444 == nitemTableIndex or 10316042 == nitemTableIndex or
			10306042 == nitemTableIndex or 10307042 == nitemTableIndex or 10308042 == nitemTableIndex then
			PushDebugMessage("#{XSQSJ_160812_31}")
			return
		end

		if tonumber(Enchange_Item1) < 0 then
			PushDebugMessage("#{ZBQH_130521_16}")
			return
		end

		local EquipPoint1 = LifeAbility : Get_Equip_Point(Enchange_Item1)
		local Equip_Level1 = LifeAbility : Get_Equip_Level(Enchange_Item1);
		local Equip_Level2 = LifeAbility : Get_Equip_Level(i_index);
		local curlevel1 = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item1);
		local curlevel2 = LifeAbility:Get_Equip_CurStrengthLevel(i_index);

		if tonumber(EquipPoint1) ~= tonumber(EquipPoint2) then			--??????

			local theAction1 = EnumAction(Enchange_Item1, "packageitem");
			local leftItemName = theAction1:GetName()

			if tonumber(Equip_Level1) < 40 then
				msg =  ScriptGlobal_Format("#{ZBQH_130521_17}",leftItemName, tostring(g_EquipName[EquipPoint1]))
			end

			if tonumber(Equip_Level1) >= 40 then
				msg =  ScriptGlobal_Format("#{ZBQH_130521_18}",leftItemName, tostring(g_EquipName[EquipPoint1]))
			end

			PushDebugMessage(msg)
			return
		end

		if tonumber(Equip_Level1) < 40 and tonumber(Equip_Level2) >= 40 then
			local theAction1 = EnumAction(Enchange_Item1, "packageitem");
			local leftItemName = theAction1:GetName()
			msg =  ScriptGlobal_Format("#{ZBQH_130521_17}",leftItemName, tostring(g_EquipName[EquipPoint1]))
			PushDebugMessage(msg)
			return
		end

		if tonumber(Equip_Level1) >= 40 and tonumber(Equip_Level2) < 40 then
			local theAction1 = EnumAction(Enchange_Item1, "packageitem");
			local leftItemName = theAction1:GetName()
			msg =  ScriptGlobal_Format("#{ZBQH_130521_18}",leftItemName, tostring(g_EquipName[EquipPoint1]))
			PushDebugMessage(msg)
			return
		end

		if tonumber(curlevel1) <= tonumber(curlevel2) then
			msg =  ScriptGlobal_Format("#{ZBQH_130521_19}",curlevel1)
			PushDebugMessage(msg)
			return
		end

		VIP_EquipNewStrengthen_Clear(1)
		VIP_EquipNewStrengthen_Info7:SetText(""..tonumber(curlevel2));

		VIP_EquipNewStrengthen_Object2:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(i_index,1);
		Enchange_Item2 = i_index
	end

	if tonumber(boxpos) == 2 then
		--hæu ki®n ði¬m ðánh tay nãi v§t ph¦m
		local EquipPoint2 = LifeAbility : Get_Equip_Point(i_index)
		if EquipPoint2 == -1 then	--??????,?????????????
			return
		end
		if  EquipPoint2 == 8 or EquipPoint2 == 9 or EquipPoint2 == 10 or EquipPoint2 == 22 or EquipPoint2 > 23 then
				PushDebugMessage("#{ZBQH_130521_14}")	--????
				return
		end

		if PlayerPackage:IsBagItemKFS(i_index) ==1 then  --?????
			PushDebugMessage("#{ZBQH_130521_15}")
			return
		end
		
		--tôn môn trang b¸ tÕm th¶i ðóng cØa
		if EquipPoint2 == 23 then
			PushDebugMessage("#{XWXT_230825_28}")
			return
		end
		
		-- C¤p 15 th¥n khí không th¬ kh¡c minh  by lishilong 2016-9-19 
		local nitemTableIndex = PlayerPackage : GetItemTableIndex( i_index )
		if nil == nitemTableIndex then
			return
		end
				
		if 10300422 == nitemTableIndex or 10302448 == nitemTableIndex or 
			10304426 == nitemTableIndex or 10305444 == nitemTableIndex or 10316042 == nitemTableIndex or
			10306042 == nitemTableIndex or 10307042 == nitemTableIndex or 10308042 == nitemTableIndex then
			PushDebugMessage("#{XSQSJ_160812_31}")
			return
		end

		if tonumber(Enchange_Item1) >= 0 then
			--hæu ki®n ði¬m ðánh phóng t¾i bên phäi
			local EquipPoint1 = LifeAbility : Get_Equip_Point(Enchange_Item1)
			local Equip_Level1 = LifeAbility : Get_Equip_Level(Enchange_Item1);
			local Equip_Level2 = LifeAbility : Get_Equip_Level(i_index);
			local curlevel1 = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item1);
			local curlevel2 = LifeAbility:Get_Equip_CurStrengthLevel(i_index);

			if tonumber(EquipPoint1) ~= tonumber(EquipPoint2) then			--??????
				local theAction1 = EnumAction(Enchange_Item1, "packageitem");
				local leftItemName = theAction1:GetName()

				if tonumber(Equip_Level1) < 40 then
					msg =  ScriptGlobal_Format("#{ZBQH_130521_17}",leftItemName, tostring(g_EquipName[EquipPoint1]))
				end

				if tonumber(Equip_Level1) >= 40 then
					msg =  ScriptGlobal_Format("#{ZBQH_130521_18}",leftItemName, tostring(g_EquipName[EquipPoint1]))
				end

				PushDebugMessage(msg)
				return
			end

			if tonumber(Equip_Level1) < 40 and tonumber(Equip_Level2) >= 40 then
				local theAction1 = EnumAction(Enchange_Item1, "packageitem");
				local leftItemName = theAction1:GetName()
				msg =  ScriptGlobal_Format("#{ZBQH_130521_17}",leftItemName, tostring(g_EquipName[EquipPoint1]))
				PushDebugMessage(msg)
				return
			end

			if tonumber(Equip_Level1) >= 40 and tonumber(Equip_Level2) < 40 then
				local theAction1 = EnumAction(Enchange_Item1, "packageitem");
				local leftItemName = theAction1:GetName()
				msg =  ScriptGlobal_Format("#{ZBQH_130521_18}",leftItemName, tostring(g_EquipName[EquipPoint1]))
				PushDebugMessage(msg)
				return
			end

			if tonumber(curlevel1) <= tonumber(curlevel2) then
				msg =  ScriptGlobal_Format("#{ZBQH_130521_19}",curlevel1)
				PushDebugMessage(msg)
				return
			end

			VIP_EquipNewStrengthen_Clear(1)
			VIP_EquipNewStrengthen_Info7:SetText(""..tonumber(curlevel2));

			VIP_EquipNewStrengthen_Object2:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(i_index,1);
			Enchange_Item2 = i_index

		else
			--hæu ki®n ði¬m ðánh phóng t¾i bên trái
			local curlevel = LifeAbility:Get_Equip_CurStrengthLevel(i_index);
			if tonumber(curlevel) <= 0 then
				PushDebugMessage("#{ZBQH_130521_21}")
				return
			end
			if PlayerPackage:IsLock(i_index) == 1 then
				PushDebugMessage("#{ZBQH_130521_20}");
				return
			end

			VIP_EquipNewStrengthen_Clear(0)
			local curlevel = LifeAbility:Get_Equip_CurStrengthLevel(i_index)
			VIP_EquipNewStrengthen_Info4:SetText(""..tonumber(curlevel));
			if tonumber(Enchange_Item1) ~= -1 then
				LifeAbility : Lock_Packet_Item(Enchange_Item1,0);
			end

			VIP_EquipNewStrengthen_Object1:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(i_index,1);
			Enchange_Item1 = i_index
		end
	end

	if tonumber(Enchange_Item1) >= 0 and tonumber(Enchange_Item2) >= 0 then
		VIP_EquipNewStrengthen_OK:Enable()
		g_check01 = -1
		g_check02 = -1
		g_check03 = -1
	else
		VIP_EquipNewStrengthen_OK:Disable()
	end

	if tonumber(Enchange_Item1) >= 0 then
		local lv = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item1);
		local NeedMoney = lv*5
		if tonumber(NeedMoney) > 100 then
			NeedMoney = 100
		end
		VIP_EquipNewStrengthen_Money : SetProperty("MoneyNumber", tostring(NeedMoney*10000));
	else
		VIP_EquipNewStrengthen_Money : SetProperty("MoneyNumber", "0");
	end
end


function VIP_EquipNewStrengthen_Buttons_Clicked()
	local msg = "";

	--nguyên trang b¸ kh¦u, b·i vì nêu lên không gi¯ng v¾i, cho nên cùng v¾i møc tiêu trang b¸ kh¦u tách ra phán ðoán
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end

	if tonumber(Enchange_Item1) < 0 then
		PushDebugMessage("#{ZBQH_130521_21}")
		return
	end

	local EquipPoint1 = LifeAbility : Get_Equip_Point(Enchange_Item1)
		if EquipPoint1 == -1 then	--??????,?????????????
			return
		end
	if  EquipPoint1 == 8 or EquipPoint1 == 9 or EquipPoint1 == 10 or EquipPoint1 == 22 or EquipPoint1 > 23 then
			PushDebugMessage("#{ZBQH_130521_21}")	--????
			return
	end

	if PlayerPackage:IsBagItemKFS(Enchange_Item1) ==1 then  --?????
		PushDebugMessage("#{ZBQH_130521_15}")
		return
	end
	
	--tôn môn trang b¸ tÕm th¶i ðóng cØa
	if EquipPoint1 == 23 then
		PushDebugMessage("#{XWXT_230825_28}")
		return
	end

	local curlevel = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item1);
	if tonumber(curlevel) <= 0 then
		PushDebugMessage("#{ZBQH_130521_22}")
		return
	end

	if PlayerPackage:IsLock(Enchange_Item1) == 1 then
		PushDebugMessage("#{ZBQH_130521_20}");
		return
	end

	if tonumber(Enchange_Item2) < 0 then
		PushDebugMessage("#{ZBQH_130521_23}")
		return
	end

	local EquipPoint2 = LifeAbility : Get_Equip_Point(Enchange_Item2)
		if EquipPoint2 == -1 then	--??????,?????????????
			return
		end
	if EquipPoint2 == 8 or EquipPoint2 == 9 or EquipPoint2 == 10 or EquipPoint2 == 22 or EquipPoint2 > 23 then
			PushDebugMessage("#{ZBQH_130521_23}")	--???? ?????????
			return
	end

	if PlayerPackage:IsBagItemKFS(Enchange_Item2) ==1 then  --?????
		PushDebugMessage("#{ZBQH_130521_15}")
		return
	end
	
	--tôn môn trang b¸ tÕm th¶i ðóng cØa
	if EquipPoint2 == 23 then
		PushDebugMessage("#{XWXT_230825_28}")
		return
	end

	local Equip_Level1 = LifeAbility : Get_Equip_Level(Enchange_Item1);
	local Equip_Level2 = LifeAbility : Get_Equip_Level(Enchange_Item2);
	local curlevel1 = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item1);
	local curlevel2 = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item2);

	if tonumber(EquipPoint1) ~= tonumber(EquipPoint2) then			--??????
		local theAction1 = EnumAction(Enchange_Item1, "packageitem");
		local leftItemName = theAction1:GetName()

		if tonumber(Equip_Level1) < 40 then
			msg =  ScriptGlobal_Format("#{ZBQH_130521_17}",leftItemName, tostring(g_EquipName[EquipPoint1]))
		end

		if tonumber(Equip_Level1) >= 40 then
			msg =  ScriptGlobal_Format("#{ZBQH_130521_18}",leftItemName, tostring(g_EquipName[EquipPoint1]))
		end

		PushDebugMessage(msg)
		return
	end

	if tonumber(Equip_Level1) < 40 and tonumber(Equip_Level2) >= 40 then
		local theAction1 = EnumAction(Enchange_Item1, "packageitem");
		local leftItemName = theAction1:GetName()
		msg =  ScriptGlobal_Format("#{ZBQH_130521_17}",leftItemName, tostring(g_EquipName[EquipPoint1]))
		PushDebugMessage(msg)
		return
	end

	if tonumber(Equip_Level1) >= 40 and tonumber(Equip_Level2) < 40 then
		local theAction1 = EnumAction(Enchange_Item1, "packageitem");
		local leftItemName = theAction1:GetName()
		msg =  ScriptGlobal_Format("#{ZBQH_130521_18}",leftItemName, tostring(g_EquipName[EquipPoint1]))
		PushDebugMessage(msg)
		return
	end

	if tonumber(curlevel1) <= tonumber(curlevel2) then
		msg =  ScriptGlobal_Format("#{ZBQH_130521_19}",curlevel1)
		PushDebugMessage(msg)
		return
	end

	local NeedMoney = curlevel1*5
	if tonumber(NeedMoney) > 100 then
		NeedMoney = 100
	end

	local playerMoney = Player:GetData("MONEY");
	local playerMoney_JZ = Player:GetData("MONEY_JZ");
	if playerMoney+playerMoney_JZ < NeedMoney*10000 then
		PushDebugMessage("#{ZBQH_130521_24}")
		return
	end

	local BindState1 = PlayerPackage:GetItemBindStatusByIndex(tonumber(Enchange_Item1));
	local BindState2 = PlayerPackage:GetItemBindStatusByIndex(tonumber(Enchange_Item2));

	if BindState1 == EB_BINDED and BindState2 ~= EB_BINDED and tonumber(g_check01) ~= 1 then
		--buµc ð¸nh nêu lên
--~ 		if IsUnbindChongLouEquip(PlayerPackage:GetItemTableIndex(tonumber(Enchange_Item2))) == 1 then
--~ 			PushDebugMessage("#{ZBQH_130521_45}")
--~ 			return
--~ 		end

		msg =  ScriptGlobal_Format("#{ZBQH_130521_27}", curlevel1)

		GameProduceLogin : ShowMessageBox( msg, "Close", "-1")
		g_check01 = 1;
		return
	end

	-- nguyên phi buµc ð¸nh Trùng Lâu  møc tiêu không phäi phi buµc ð¸nh Trùng Lâu · ngoài phi buµc ð¸nh ðÕo cø
	local nEquipTableIndex1	= PlayerPackage : GetItemTableIndex( tonumber(Enchange_Item1) )
	local nEquipTableIndex2	= PlayerPackage : GetItemTableIndex( tonumber(Enchange_Item2) )
	if 1 == IsUnbindChongLouEquip(nEquipTableIndex1) 
			and 1 ~= IsUnbindChongLouEquip(nEquipTableIndex2) 
			and EB_BINDED ~= BindState2 
			and tonumber(g_check02) ~= 1 then

		msg =  ScriptGlobal_Format("#{ZBQH_250109_01}", curlevel1)

		GameProduceLogin : ShowMessageBox( msg, "Close", "-1")
		g_check02 = 1;
		return
	end

	if tonumber(curlevel2) > 0 and tonumber(g_check03) ~= 1 then
		--c¤p b§c bao trùm nêu lên
		msg =  ScriptGlobal_Format("#{ZBQH_130521_26}", curlevel1)

		GameProduceLogin : ShowMessageBox( msg, "Close", "-1")
		g_check03 = 1;
		return
	end

	g_check01 = -1;
	g_check02 = -1;
	g_check03 = -1;

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("FinishMoveEnhance");
		Set_XSCRIPT_ScriptID(809262);
		Set_XSCRIPT_Parameter(0,Enchange_Item1);
		Set_XSCRIPT_Parameter(1,Enchange_Item2);
		Set_XSCRIPT_Parameter(2,1);--2015 VIP????? By YuanPeiLong
		Set_XSCRIPT_ParamCount(3);--2015 VIP????? By YuanPeiLong
	Send_XSCRIPT();

end

function VIP_EquipNewStrengthen_Clear(pos)
	if tonumber(pos) == 0 then
		if Enchange_Item1 ~= -1 then
			VIP_EquipNewStrengthen_Object1:SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(Enchange_Item1,0);
			Enchange_Item1 = -1
		end
		VIP_EquipNewStrengthen_Info4:SetText("");
		VIP_EquipNewStrengthen_Money : SetProperty("MoneyNumber", "0");
	end
	if Enchange_Item2 ~= -1 then
		VIP_EquipNewStrengthen_Object2:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(Enchange_Item2,0);
		Enchange_Item2 = -1
	end
	VIP_EquipNewStrengthen_Info7:SetText("");

	g_check01 = -1;
	g_check02 = -1;
	g_check03 = -1;
	VIP_EquipNewStrengthen_OK:Disable()

	local playerMoney = Player:GetData("MONEY");
	VIP_EquipNewStrengthen_SelfMoney:SetProperty("MoneyNumber", playerMoney);
	VIP_EquipNewStrengthen_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
end

function VIP_EquipNewStrengthen_OnHiden()
	VIP_EquipNewStrengthen_Clear(0);
	this:Hide()
end

function VIP_EquipNewStrengthen_Frame_On_ResetPos()
  VIP_EquipNewStrengthen_Frame:SetProperty("UnifiedPosition", g_VIP_EquipNewStrengthen_Frame_UnifiedPosition);
end

function VIP_EquipNewStrengthen_Object1_RClicked()
			VIP_EquipNewStrengthen_Clear(0);
end

function VIP_EquipNewStrengthen_Object2_RClicked()
			VIP_EquipNewStrengthen_Clear(1);
end

--2015 VIP tùy thân di công nång  By YuanPeiLong
function VIP_EquipNewStrengthen_FenYe_Clicked( nIndex )
	
	if not(nIndex==1 or nIndex==2 or nIndex==3 or nIndex==4) then
		return
	end

	local nUI = 0
	if 1 == nIndex then
		nUI = 98760001
	elseif 2 == nIndex then
		return
	elseif 3 == nIndex then
		nUI = 98760003
	elseif 4 == nIndex then
		nUI = 98760004
	else
		return
	end
	if nUI ~= 0 then
		Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipNewStrengthen_Frame:GetProperty("UnifiedPosition"), 1)
		PushEvent("UI_COMMAND", nUI)
		VIP_EquipNewStrengthen_OnHiden()
		this:Hide()
	end	
	
end

function VIP_EquipNewStrengthen_OpenVipZZEquipTransfer()

	Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipNewStrengthen_Frame:GetProperty("UnifiedPosition"), 1)
	VIP_EquipNewStrengthen_OnHiden()
	this:Hide()
	Lua_OpenVipZZEquipTransfer()
end
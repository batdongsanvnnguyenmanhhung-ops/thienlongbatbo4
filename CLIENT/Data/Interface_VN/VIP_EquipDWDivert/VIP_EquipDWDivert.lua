--2015 VIPËæÉíÒÆ¹¦ÄÜ By YuanPeiLong
local Divert_Item1 = -1;
local Divert_Item2 = -1;
--local g_Object = -1;
local g_check = -1;--ÊÇ·ñ¶þ´ÎÈ·ÈÏ

local EQUIP_SHENQI_BEGIN = 10300000
local EQUIP_SHENQI_END = 10399999

local EB_FREE_BIND = 0;				-- ÎÞ°ó¶¨ÏÞÖÆ
local EB_BINDED = 1;				-- ÒÑ¾­°ó¶¨
local	EB_GETUP_BIND =2			-- Ê°È¡°ó¶¨
local	EB_EQUIP_BIND =3			-- ×°±¸°ó¶¨

local g_EquipName = {
	[0]		="Vû Khí",
	[1]		="Mão",
	[2]		="Y Phøc",
	[3]		="Hµ Thü",
	[4]		="Hài"  ,
	[5]		="Yêu Ðai",
	[6]		="Gi¾i Chï",
	[7]	    ="HÕng Liên",
	[8]		="CßÞi",
	[9]		="Túi",
	[10]	="Ô rß½ng",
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
	[21]	="Hào Hi®p „n"
	}


local g_VIP_EquipDWDivert_Frame_UnifiedPosition;

function VIP_EquipDWDivert_PreLoad()

	this:RegisterEvent("UI_COMMAND")

	this:RegisterEvent("EQUIP_DW_DIVERT")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("TAKE_STENGTHEN_ITEM")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false);
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false);
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)--TT:192064
end

function VIP_EquipDWDivert_OnLoad()

	g_VIP_EquipDWDivert_Frame_UnifiedPosition=VIP_EquipDWDivert_Frame:GetProperty("UnifiedPosition");
end

function VIP_EquipDWDivert_OnEvent(event)
	if ( event == "UI_COMMAND" ) then
		--if tonumber(arg0) == 20141216 then	--´ò¿ª½çÃæ
		if tonumber(arg0) == 98760003 then	--´ò¿ª½çÃæ
			-- local type = Get_XParam_INT(0);
			-- if tonumber(type) == 1 then
				-- --´ò¿ª´°¿Ú
				-- local targetid = Get_XParam_INT(1);
				-- local objCared = DataPool : GetNPCIDByServerID(targetid);
				-- if tonumber(objCared)==nil or  tonumber(objCared)== -1 then
					-- PushDebugMessage("server´«¹ýÀ´µÄÊý¾ÝÓÐÎÊÌâ¡£");
					-- return;
				-- end
				-- VIP_EquipDWDivert_BeginCareObject(objCared);
				-- VIP_EquipDWDivert_Clear(0);
				-- this:Show();
				-- return
			-- elseif tonumber(type) == 2 then
				-- return
			-- end
			VIP_EquipDWDivert_Clear(0);
			local GemUnionPos = Variable:GetVariable("2014SuiShenUnionPos");
			if(GemUnionPos ~= nil) then
				VIP_EquipDWDivert_Frame:SetProperty("UnifiedPosition", GemUnionPos);
			end
			VIP_EquipDWDivert_FenYe3:SetCheck(1)			
			
			--VIP_EquipDWDivert_Clear(0);
			this:Show();
			return			
		end
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide()
	elseif event == "OBJECT_CARED_EVENT" then
	
		-- if(g_Object ~= DataPool:GetCurDialogNpcId()) then
			-- return;
		-- end
		-- --Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
		-- if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- g_Object = -1;
			-- this:CareObject(tonumber(g_Object), 0, "EquipDWDivert");
			-- VIP_EquipDWDivert_OnHiden()
		-- end
	elseif  ( event == "EQUIP_DW_DIVERT" and this:IsVisible() ) then
		--¸üÐÂ´°¿ÚÉÏµÄ×°±¸
		if tonumber(arg0) == 0 or tonumber(arg0) == 1 or tonumber(arg0) == 2 then
			VIP_EquipDWDivert_Update(arg0,arg1);
		end

		local playerMoney = Player:GetData("MONEY");
		VIP_EquipDWDivert_SelfMoney:SetProperty("MoneyNumber", playerMoney);
		VIP_EquipDWDivert_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ")); --zchw

	elseif	( event == "PACKAGE_ITEM_CHANGED_EX" ) then
		if (tonumber(Divert_Item1) == tonumber(arg0)) then
			VIP_EquipDWDivert_Clear(0);
		end
		if (tonumber(Divert_Item2) == tonumber(arg0)) then
			VIP_EquipDWDivert_Clear(2);
		end
	elseif (event == "TAKE_STENGTHEN_ITEM" and this:IsVisible()) then
		if arg0 == "G167" then		--ÒÆ³ý×ó±ß,ÒªÁ¬Í¬ÓÒ±ßÒ»ÆðÒÆ³ý
			VIP_EquipDWDivert_Clear(0)
		elseif arg0 == "G168" then		--ÒÆ³ýÓÒ±ß,²»ÐèÒªÀí»á×ó±ß
			VIP_EquipDWDivert_Clear(2)
		end
	elseif (event == "RESUME_ENCHASE_GEM_EX") then
		if arg0 == "167" then		--ÒÆ³ý×ó±ß,ÒªÁ¬Í¬ÓÒ±ßÒ»ÆðÒÆ³ý
			VIP_EquipDWDivert_Clear(0)
		elseif arg0 == "168" then		--ÒÆ³ýÓÒ±ß,²»ÐèÒªÀí»á×ó±ß
			VIP_EquipDWDivert_Clear(2)
		end
	elseif (event == "ADJEST_UI_POS" ) then
		VIP_EquipDWDivert_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		VIP_EquipDWDivert_Frame_On_ResetPos()
	elseif	( event == "MONEY_CHANGE_EX" ) then
		VIP_EquipDWDivert_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif (event == "MONEYJZ_CHANGE_EX") then
		VIP_EquipDWDivert_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
	end
end

-- function VIP_EquipDWDivert_BeginCareObject(objCared)
	-- g_Object = objCared;
	-- this:CareObject(tonumber(g_Object), 1, "EquipDWDivert");
-- end

function VIP_EquipDWDivert_Update(boxpos,Item_index)

	--Ô´×°±¸¿Ú, ÒòÎªÌáÊ¾²»Ò»Ñù,ËùÒÔÒªºÍÄ¿±ê×°±¸¿Ú·Ö¿ªÅÐ¶Ï
	--ÅÐ¶Ïµç»°ÃÜ±£ºÍ¶þ¼¶ÃÜÂë±£»¤
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end
	
	local i_index = tonumber(Item_index)
	local theAction = EnumAction(i_index, "packageitem");
	local msg = ""

	local EquipPoint = LifeAbility : Get_Equip_Point(i_index)
	if EquipPoint == -1 then	--Èç¹û²»ÊÇ×°±¸,´úÂëÀïÒÑ¾­ÓÐ·µ»ØµÄ´íÎóÐÅÏ¢
		return
	end
	
	if EquipPoint == 8 or EquipPoint == 9 or EquipPoint == 10 or EquipPoint == 16 then
		PushDebugMessage("#{DWZY_141216_13}")	--ÎÞ·¨½øÐÐÇ¿»¯×ªÒÆ
		return
	end
	
	--×ÚÃÅ×°±¸ÔÝÊ±¹Ø±Õ
	if EquipPoint == 23 then
		PushDebugMessage("#{XWXT_230825_29}")
		return
	end
	
	if tonumber(boxpos) == 0 then
		-- ÅÐ¶Ï×ó±ßµÄ
		
		local IsHaveDiaowen = LifeAbility:IsEquipHaveDiaowen(i_index)
		
		if IsHaveDiaowen~=1 then
			PushDebugMessage("#{DWZY_141216_14}")
			return
		end			

		if PlayerPackage:IsLock(i_index) == 1 then
			PushDebugMessage("#{DWZY_141216_15}");
			return
		end

		VIP_EquipDWDivert_Clear(0)
		VIP_EquipDWDivert_Object1:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(i_index,1);
		Divert_Item1 = i_index
		
	end

	if tonumber(boxpos) == 1 then
		--ÅÐ¶ÏÓÒ±ßµÄ
		
		if tonumber(Divert_Item1) < 0 then
			PushDebugMessage("#{DWZY_141216_19}")
			return
		end
		
		local IsHaveDiaowen = LifeAbility:IsEquipHaveDiaowen(i_index)
	
		if IsHaveDiaowen == 1 then
			PushDebugMessage("#{DWZY_141216_18}")
			return
		end
		
		local EquipPoint1 = LifeAbility : Get_Equip_Point(Divert_Item1)
		if EquipPoint ~= EquipPoint1 then
			PushDebugMessage("#{DWZY_141216_20}")
			return
		end
				
		if tonumber(Divert_Item1) < 0 then
			PushDebugMessage("#{ZBQH_130521_16}")
			return
		end
		
		local haveIndentify = LifeAbility:IsIndentify(i_index)
		if haveIndentify ~= 1 then
			PushDebugMessage("#{DWZY_141216_43}")
			return
		end

		local EquipIndex2 = PlayerPackage:GetItemTableIndex(i_index)
		local Equip_Level2 = LifeAbility : Get_Equip_Level(i_index);
		local isSuperWeapon = 0
		if EquipIndex2 >= EQUIP_SHENQI_BEGIN and EquipIndex2 <= EQUIP_SHENQI_END then
			isSuperWeapon = 1
		end
	
		if Equip_Level2 < 50 and EquipPoint ~= 17 and isSuperWeapon == 0 then
			PushDebugMessage("#{DWZY_141216_37}")
			return
		end

		VIP_EquipDWDivert_Clear(2)

		VIP_EquipDWDivert_Object2:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(i_index,1);
		Divert_Item2 = i_index
	end

	if tonumber(boxpos) == 2 then
		--ÓÒ¼üµã»÷±³°üµÄÎïÆ·
		if tonumber(Divert_Item1) >= 0 then
			--×ó±ßÓÐÁË,ÎÞÌõ¼þ·ÅÓÒ±ß
			local IsHaveDiaowen = LifeAbility:IsEquipHaveDiaowen(i_index)
			if IsHaveDiaowen == 1 then
				PushDebugMessage("#{DWZY_141216_18}")
				return
			end
			
			local EquipPoint1 = LifeAbility : Get_Equip_Point(Divert_Item1)
			if EquipPoint ~= EquipPoint1 then
				PushDebugMessage("#{DWZY_141216_20}")
				return
			end
			
			local haveIndentify = LifeAbility:IsIndentify(i_index)
			if haveIndentify ~= 1 then
				PushDebugMessage("#{DWZY_141216_43}")
				return
			end

			
			local EquipIndex2 = PlayerPackage:GetItemTableIndex(i_index)
			local Equip_Level2 = LifeAbility : Get_Equip_Level(i_index);
			local isSuperWeapon = 0
			if EquipIndex2 >= EQUIP_SHENQI_BEGIN and EquipIndex2 <= EQUIP_SHENQI_END then
				isSuperWeapon = 1
			end
		
			if Equip_Level2 < 50 and EquipPoint ~= 17 and isSuperWeapon == 0 then
				PushDebugMessage("#{DWZY_141216_37}")
				return
			end
	
			VIP_EquipDWDivert_Clear(2)
	
			VIP_EquipDWDivert_Object2:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(i_index,1);
			Divert_Item2 = i_index
		end
		
		if tonumber(Divert_Item1) < 0 then
			--×ó±ßÃ»ÓÐ,ÎÞÌõ¼þ·Å×ó±ß
			local IsHaveDiaowen = LifeAbility:IsEquipHaveDiaowen(i_index)
			
			if IsHaveDiaowen~=1 then
				PushDebugMessage("#{DWZY_141216_14}")
				return
			end				
	
			if PlayerPackage:IsLock(i_index) == 1 then
				PushDebugMessage("#{DWZY_141216_15}");
				return
			end
	
			VIP_EquipDWDivert_Clear(0)
			VIP_EquipDWDivert_Object1:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(i_index,1);
			Divert_Item1 = i_index
		end
	
	end

	if tonumber(Divert_Item1) >= 0 then
		--Ë¢ÐÂÏûºÄ
		local msg1,msg2= LifeAbility:GetEquipDiaowen_Name(Divert_Item1)
		if msg1~="" and msg2~=""then
			local dwId,dwlevel = LifeAbility:GetEquitDiaowenID(Divert_Item1)
			local dwIdEx,dwlevelEx = LifeAbility:GetEquitDiaowenIDEx(Divert_Item1)
			local msg = "#{SSXDW_140819_09}: "..msg1.."-"..msg2.."("..dwlevel.."#{SSXDW_140819_67} -"..dwlevelEx.."#{SSXDW_140819_67})"
			VIP_EquipDWDivert_Info4:SetText( msg )

		elseif msg1 ~= "" then
			local dwId,dwlevel = LifeAbility:GetEquitDiaowenID(Divert_Item1)
			local strName = LifeAbility:GetWearedDiaoWenName(dwId)
			VIP_EquipDWDivert_Info4:SetText( "#cFF0000"..strName )
		end

		if msg1 == "" then
			VIP_EquipDWDivert_Clear(0)
			return
		end
		local costMoney = 100000
		if msg2~="" then
			costMoney = 200000
		end
	
		VIP_EquipDWDivert_Money : SetProperty("MoneyNumber", tostring(costMoney));
	else
		VIP_EquipDWDivert_Money : SetProperty("MoneyNumber", "0");
	end

	if tonumber(Divert_Item1) >= 0 and tonumber(Divert_Item2) >= 0 then
		VIP_EquipDWDivert_OK:Enable()
		g_check = -1
	else
		VIP_EquipDWDivert_OK:Disable()
	end

end


function VIP_EquipDWDivert_OK_Clicked()
	local msg = "";

	--Ô´×°±¸¿Ú, ÒòÎªÌáÊ¾²»Ò»Ñù,ËùÒÔÒªºÍÄ¿±ê×°±¸¿Ú·Ö¿ªÅÐ¶Ï
	--ÅÐ¶Ïµç»°ÃÜ±£ºÍ¶þ¼¶ÃÜÂë±£»¤
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	-- ÅÐ¶ÏÊÇ·ñÎª°²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{ZYXT_120528_16}")
		return
	end

	if tonumber(Divert_Item1) < 0 then
		PushDebugMessage("#{DWZY_141216_19}")
		return
	end

	local EquipPoint1 = LifeAbility : Get_Equip_Point(Divert_Item1)
	if EquipPoint1 == -1 then	--Èç¹û²»ÊÇ×°±¸,´úÂëÀïÒÑ¾­ÓÐ·µ»ØµÄ´íÎóÐÅÏ¢
		return
	end
	if EquipPoint1 == 8 or EquipPoint1 == 9 or EquipPoint1 == 10 or EquipPoint1 == 16 then
			PushDebugMessage("#{DWZY_141216_30}")	--²»ÊÇ×°±¸
			return
	end

	if PlayerPackage:IsLock(Divert_Item1) == 1 then
		PushDebugMessage("#{DWZY_141216_32}");
		return
	end

	if tonumber(Divert_Item2) < 0 then
		PushDebugMessage("#{DWZY_141216_33}")
		return
	end

	local EquipPoint2 = LifeAbility : Get_Equip_Point(Divert_Item2)
		if EquipPoint2 == -1 then	--Èç¹û²»ÊÇ×°±¸,´úÂëÀïÒÑ¾­ÓÐ·µ»ØµÄ´íÎóÐÅÏ¢
			return
		end
	if EquipPoint2 == 8 or EquipPoint2 == 9 or EquipPoint2 == 10 or EquipPoint2 == 22 or EquipPoint2 > 23 then
			PushDebugMessage("#{DWZY_141216_34}")	--²»ÊÇ×°±¸ ºÍÉÏ±ßµÄÌáÊ¾²»Ò»Ñù
			return
	end

	if tonumber(EquipPoint1) ~= tonumber(EquipPoint2) then			--
		PushDebugMessage("#{DWZY_141216_36}")
		return
	end
	
	--×ÚÃÅ×°±¸ÔÝÊ±¹Ø±Õ
	if EquipPoint1 == 23 then
		PushDebugMessage("#{XWXT_230825_29}")
		return
	end

	local haveIndentify = LifeAbility:IsIndentify(Divert_Item2)
	if haveIndentify ~= 1 then
		PushDebugMessage("#{DWZY_141216_43}")
		return
	end
	
	local EquipIndex2 = PlayerPackage:GetItemTableIndex(Divert_Item2)
	local Equip_Level2 = LifeAbility : Get_Equip_Level(Divert_Item2);
	local isSuperWeapon = 0
	if EquipIndex2 >= EQUIP_SHENQI_BEGIN and EquipIndex2 <= EQUIP_SHENQI_END then
		isSuperWeapon = 1
	end

	if Equip_Level2 < 50 and EquipPoint2 ~= 17 and isSuperWeapon == 0 then
		PushDebugMessage("#{DWZY_141216_37}")
		return
	end


	local costMoney = 100000
	local IsDiaowenEx = LifeAbility:IsEquipHaveDiaowenEx(Divert_Item1)
	if IsDiaowenEx == 1 then
		costMoney = 200000
	end

	local playerMoney = Player:GetData("MONEY");
	local playerMoney_JZ = Player:GetData("MONEY_JZ");
	if playerMoney+playerMoney_JZ < costMoney then
		PushDebugMessage("#{DWZY_141216_40}")
		return
	end

	local BindState2 = PlayerPackage:GetItemBindStatusByIndex(tonumber(Divert_Item2));

	if BindState2 ~= EB_BINDED and tonumber(g_check) ~= 1 then
		--°ó¶¨ÌáÊ¾
		if IsUnbindChongLouEquip(PlayerPackage:GetItemTableIndex(tonumber(Divert_Item2))) ~= 1 then
			--·Ç°ó¶¨ÖØÂ¥ÒÔÍâµÄ·Ç°ó¶¨×°±¸,ÐèÒªµ¯³ö¶þ´ÎÈ·ÈÏ	
			GameProduceLogin : ShowMessageBox( "#{DWZY_141216_38}", "Close", "-1")
			g_check = 1;
			return
		end
	end

	g_check = -1;

	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("DoDiaowenDivert");
		Set_XSCRIPT_ScriptID(809272);
		Set_XSCRIPT_Parameter(0,Divert_Item1);
		Set_XSCRIPT_Parameter(1,Divert_Item2);
		Set_XSCRIPT_Parameter(2,1);--2015 VIPËæÉíÒÆ¹¦ÄÜ By YuanPeiLong
		Set_XSCRIPT_ParamCount(3);--2015 VIPËæÉíÒÆ¹¦ÄÜ By YuanPeiLong
	Send_XSCRIPT();

end

function VIP_EquipDWDivert_Clear(pos)
	if tonumber(pos) == 0 or tonumber(pos) == 1 then
		if Divert_Item1 ~= -1 then
			LifeAbility : Lock_Packet_Item(Divert_Item1,0);
			VIP_EquipDWDivert_Object1:SetActionItem(-1);
			Divert_Item1 = -1
		end
		VIP_EquipDWDivert_Info4:SetText("");
		VIP_EquipDWDivert_Money : SetProperty("MoneyNumber", "0");
	end
	if tonumber(pos) == 0 or tonumber(pos) == 2 then
		if Divert_Item2 ~= -1 then
			LifeAbility : Lock_Packet_Item(Divert_Item2,0);
			VIP_EquipDWDivert_Object2:SetActionItem(-1);
			Divert_Item2 = -1
		end
	end

	g_check = -1;
	VIP_EquipDWDivert_OK:Disable()

	local playerMoney = Player:GetData("MONEY");
	VIP_EquipDWDivert_SelfMoney:SetProperty("MoneyNumber", playerMoney);
	VIP_EquipDWDivert_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"));
end

function VIP_EquipDWDivert_OnHiden()
	VIP_EquipDWDivert_Clear(0);
	this:Hide()
end

function VIP_EquipDWDivert_Frame_On_ResetPos()
  VIP_EquipDWDivert_Frame:SetProperty("UnifiedPosition", g_VIP_EquipDWDivert_Frame_UnifiedPosition);
end

function VIP_EquipDWDivert_Object1_RClicked()
			VIP_EquipDWDivert_Clear(0);
end

function VIP_EquipDWDivert_Object2_RClicked()
			VIP_EquipDWDivert_Clear(2);
end

--2015 VIPËæÉíÒÆ¹¦ÄÜ By YuanPeiLong
function VIP_EquipDWDivert_FenYe_Clicked( nIndex )

	if not(nIndex==1 or nIndex==2 or nIndex==3 or nIndex==4) then
		return
	end

	local nUI = 0
	if 1 == nIndex then
		nUI = 98760001
	elseif 2 == nIndex then
		nUI = 98760002
	elseif 3 == nIndex then
		return
	elseif 4 == nIndex then
		nUI = 98760004
	else
		return
	end
	if nUI ~= 0 then
		Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipDWDivert_Frame:GetProperty("UnifiedPosition"), 1)
		PushEvent("UI_COMMAND", nUI)
		VIP_EquipDWDivert_OnHiden()
		this:Hide()
	end	
	
end

function VIP_EquipDWDivert_OpenVipZZEquipTransfer()

	Variable:SetVariable("2014SuiShenUnionPos", VIP_EquipDWDivert_Frame:GetProperty("UnifiedPosition"), 1)
	VIP_EquipDWDivert_OnHiden()
	this:Hide()
	Lua_OpenVipZZEquipTransfer()
end

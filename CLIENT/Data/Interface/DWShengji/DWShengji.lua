--****************************
--µñÎÆÖ±½ÓÉý¼¶
-- ÛÌÚÂð£¿Ò»µãÒ²²»£¬ÄÖÌÚ¶øÒÑ
--****************************
local MAX_OBJ_DISTANCE = 3.0
local g_CaredNpc = -1

local g_DWShengji_Item = -1--???????????????

local g_DWShengji_Frame_UnifiedPosition;
local g_DWShengji_BindConfirmed = 0


-- ½ð²ÏË¿, Ç¿»¯ÓÃµÄµÀ¾ß, °´   °ó¶¨ -> Ôª±¦½»Ò× -> Ëæ±ã½»Ò× Ë³ÐòÊ¹ÓÃ
local g_DWQIANGHUA_ToolItem = {20310168, 20310166, 20310167}
local g_DWQIANGHUA_UnbindItem = {20310166, 20310167}
--=========================================================
-- ×¢²á´°¿Ú¹ØÐÄµÄËùÓÐÊÂ¼þ
--=========================================================
function DWShengji_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_EQUIPDWLEVELUP")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM",false)
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	--Ôª±¦
	this:RegisterEvent("UPDATE_YUANBAO");
	this:RegisterEvent("UPDATE_BIND_YUANBAO");
	--°ó¶¨È·ÈÏ
	this:RegisterEvent("BINDSURE_EQUIPDWLEVELUP");
	this:RegisterEvent("DW_QHSJ_UI_CHANGE");
end

--=========================================================
-- ÔØÈë³õÊ¼»¯
--=========================================================
function DWShengji_OnLoad()
	g_DWShengji_Item = -1
	g_DWShengji_BindConfirmed = 0

	g_DWShengji_Frame_UnifiedPosition=DWShengji_Frame:GetProperty("UnifiedPosition");
end

--=========================================================
-- ÊÂ¼þ´¦Àí
--=========================================================
function DWShengji_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20141204) then
		local xx = Get_XParam_INT(0)
		g_CaredNpc = DataPool:GetNPCIDByServerID(xx)
		if g_CaredNpc == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end
		BeginCareObject_DWShengji()
		DWShengji_Clear()
		DWShengji_UpdateBasic()
		this:Show()
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if (tonumber(arg0) ~= g_CaredNpc) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1=="destroy") then
			DWShengji_Close()
		end
	elseif (event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if (arg0~= nil and -1 == tonumber(arg0)) then
			return
		end
		if (g_DWShengji_Item == tonumber(arg0)) then
			--DWShengji_Resume_DWInfo()
			DWShengji_Update(tonumber(arg0),0)
		end
		DWShengji_UpdateBasic()
	elseif (event == "UPDATE_EQUIPDWLEVELUP" and this:IsVisible() ) then
--PushDebugMessage("UPDATE_EQUIPDWLEVELUP")
		if arg0 ~= nil then
			DWShengji_Update(arg0,1)
			DWShengji_UpdateBasic()
		end
	elseif (event == "RESUME_ENCHASE_GEM" and this:IsVisible()) then
		if (arg0 ~= nil) then
			DWShengji_Resume_DWInfo()
			DWShengji_UpdateBasic()
		end
	--Å²×§
	elseif (event == "ADJEST_UI_POS" ) then
		DWShengji_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		DWShengji_Frame_On_ResetPos()
	--Ôª±¦
	elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		DWShengji_UpdateBasic()
	elseif (event == "UPDATE_BIND_YUANBAO" and this:IsVisible()) then
		DWShengji_UpdateBasic()
	elseif (event == "BINDSURE_EQUIPDWLEVELUP" and this:IsVisible() and tonumber(arg0)==1) then
		g_DWShengji_BindConfirmed=1
	elseif (event == "DW_QHSJ_UI_CHANGE" and tonumber(arg0)==2) then
		if tonumber(arg1) == nil then
			return
		end
		g_CaredNpc = tonumber(arg1)
		BeginCareObject_DWShengji()
		DWShengji_Clear()
		DWShengji_UpdateBasic()
		--µ÷ û½çÃæÎ»ÖÃ
		if tostring(arg2) ~= nil then
			DWShengji_Frame:SetProperty("UnifiedPosition", tostring(arg2));
		end
		this:Show()
	end
end

--=========================================================
-- ¸üÐÂ»ù±¾ÏÔÊ¾ÐÅÏ¢
--=========================================================
function DWShengji_UpdateBasic()
	--ÓµÓÐ°ó¶¨Ôª±¦
	DWShengji_Bangdingyuangbao_Text:SetText(tostring(Player:GetData("BIND_YUANBAO")));
	--ÓµÓÐÔª±¦
	DWShengji_Yuanbao_Text:SetText(tostring(Player:GetData("YUANBAO")));
	--±³°üÄÚÎ´Ëø¶¨µÄ½ð²ÏË¿
	local toolNumInBag = 0		-- ??????????
	for i, tbIndex in ipairs(g_DWQIANGHUA_ToolItem) do
		toolNumInBag = toolNumInBag + PlayerPackage:CountAvailableItemByIDTable(tonumber(tbIndex))
	end
	DWShengji_JCSown_Text:SetText(tostring(toolNumInBag))
end

--=========================================================
-- ÖØÖÃ½çÃæ
--=========================================================
function DWShengji_Clear()
	if g_DWShengji_Item ~= -1 then
		DWShengji_Object:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_DWShengji_Item, 0)
		g_DWShengji_Item = -1
	end
	DWShengji_Type1_name:SetText("#{DWSJ_141202_51}")
	DWShengji_Type2_name:SetText("#{DWSJ_141202_51}")
	DWShengji_Type1_Level:ResetList()
	DWShengji_Type1_Level:AddTextItem("#{DWSJ_141202_5}" ,0)--????
	DWShengji_Type1_Level:SetCurrentSelect(0);
	--DWShengji_Type1_Level:Disable()
	DWShengji_Type2_Level:ResetList()
	DWShengji_Type2_Level:AddTextItem("#{DWSJ_141202_5}" ,0)--????
	DWShengji_Type2_Level:SetCurrentSelect(0);
	--DWShengji_Type2_Level:Disable()
	DWShengji_Type1_Info:SetText("")
	DWShengji_Type2_Info:SetText("")
	DWShengji_Type2:Hide()
	--ÐèÒªµÄ½ð²ÏË¿ÊýÁ¿
	DWShengji_JCSneed_Text:SetText("")
	DWShengji_OK:Disable()
	g_DWShengji_BindConfirmed = 0
	--°´Å¥ÏÔÊ¾
	DWShengji_Type1_Leveltip:Show()
end

--=========================================================
-- ¸üÐÂ½çÃæ
--=========================================================
function DWShengji_Update(itemIndex,bNotice)
	g_DWShengji_BindConfirmed = 0
	local index = tonumber(itemIndex)--????
	local theAction = EnumAction(index, "packageitem")

	if theAction:GetID() ~= 0 then
		--ÊÇ·ñÎªÊ´¿ÌÁËµñÎÆµÄ×°±¸
		local ret = PlayerPackage:CanEquipDiaowen_Enchase(index)
		local retEx = PlayerPackage:CanEquipDiaowen_EnchaseEx(index)
		if ret == -1 then
			-- ·Ç×°±¸
			PushDebugMessage("#{DWSJ_141202_15}")
			return
		end
		if ret == -2 then
			-- ²»ÊÇÒ»¸öÒÑ¾­Ê´¿ÌÁËµñÎÆµÄ×°±¸
			PushDebugMessage("#{DWSJ_141202_18}")
			return
		end
		if ret == -3 and retEx == -3 then
			--Âú¼¶
			if bNotice==1 then
				PushDebugMessage("#{DWSJ_141202_19}")
			else
				DWShengji_Type1_Level:ResetList()
				DWShengji_Type1_Level:AddTextItem("#{DWSJ_141202_6}" ,0)--?????
				DWShengji_Type1_Level:SetCurrentSelect(0);
				--DWShengji_Type1_Level:Disable()
				DWShengji_Type2_Level:ResetList()
				DWShengji_Type2_Level:AddTextItem("#{DWSJ_141202_6}" ,0)--?????
				DWShengji_Type2_Level:SetCurrentSelect(0);
				--DWShengji_Type2_Level:Disable()
				DWShengji_Type1_Info:SetText("")
				DWShengji_Type2_Info:SetText("")
			end
			return
		end
		local dwIdEx,dwlevelEx = PlayerPackage:GetEquitDiaowenIDEx(index)
		--PushDebugMessage("dwIdEx="..dwIdEx.." dwlevelEx="..dwlevelEx)
		if ret == -3 and dwIdEx<=0 then
			--Âú¼¶
			if bNotice==1 then
				PushDebugMessage("#{DWSJ_141202_19}")
			else
				DWShengji_Type1_Level:ResetList()
				DWShengji_Type1_Level:AddTextItem("#{DWSJ_141202_6}" ,0)--?????
				DWShengji_Type1_Level:SetCurrentSelect(0);
				--DWShengji_Type1_Level:Disable()
				DWShengji_Type1_Info:SetText("")
			end
			return
		end
		--²»¼ì²â¼ÓËø

		-- Èç¹û¿ ¸ñÄÚÒÑ¾­ÓÐÍ¼ÑùÁË, Ìæ»»Ö®
		if g_DWShengji_Item ~= -1 then
			LifeAbility:Lock_Packet_Item(g_DWShengji_Item, 0)
		end

		DWShengji_Object:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(index, 1)
		g_DWShengji_Item = index
		--Òþ²Ø°´Å¥
		DWShengji_Type1_Leveltip:Hide()

		--¸üÐÂÂÒÆß°ËÔãµÄ¶«Î÷
		local msg1,msg2= PlayerPackage:GetEquipDiaowen_Name(index)
		--ÏÔÒþ¶øÒÑ
		if msg2=="" then
			DWShengji_Type2:Hide()
		else
			DWShengji_Type2:Show()
		end
		--Ãû³Æand so on
		if msg1~="" and msg2~=""then
			--Ë«ÊôÐÔµñÎÆ
			local strname1 = ScriptGlobal_Format("#{DWSJ_141202_53}",msg1)
			DWShengji_Type1_name:SetText(strname1)--"#{SSXDW_140819_73}·"..
			local strname2 = ScriptGlobal_Format("#{DWSJ_141202_53}",msg2)
			DWShengji_Type2_name:SetText(strname2)--"#{SSXDW_140819_73}·"..
			--level
			local dwId,dwlevel = PlayerPackage:GetEquitDiaowenID(index)
			local dwIdEx,dwlevelEx = PlayerPackage:GetEquitDiaowenIDEx(index)
			if dwlevel<=0 then return end;
			if dwlevelEx<=0 then return end;
			--µÚÒ»Ì×ÊôÐÔ10¼¶
			if dwlevel==10 then
				DWShengji_Type1_Level:ResetList()
				DWShengji_Type1_Level:AddTextItem("#{DWSJ_141202_6}" ,0)--?????
				DWShengji_Type1_Level:SetCurrentSelect(0);
				--DWShengji_Type1_Level:Disable()
			else
				DWShengji_Type1_Level:ResetList()
				DWShengji_Type1_Level:AddTextItem("#{DWSJ_141202_5}" ,0)--????
				for i=dwlevel+1,10 do
					DWShengji_Type1_Level:AddTextItem(tostring(i) ,i)
				end
				DWShengji_Type1_Level:SetCurrentSelect(0);
				--DWShengji_Type1_Level:Enable()
			end
			--µÚ¶þÌ×ÊôÐÔ10¼¶
			if dwlevelEx==10 then
				DWShengji_Type2_Level:ResetList()
				DWShengji_Type2_Level:AddTextItem("#{DWSJ_141202_6}" ,0)--?????
				DWShengji_Type2_Level:SetCurrentSelect(0);
				--DWShengji_Type2_Level:Disable()
			else
				DWShengji_Type2_Level:ResetList()
				DWShengji_Type2_Level:AddTextItem("#{DWSJ_141202_5}" ,0)--????
				for i=dwlevelEx+1,10 do
					DWShengji_Type2_Level:AddTextItem(tostring(i) ,i)
				end
				DWShengji_Type2_Level:SetCurrentSelect(0);
				--DWShengji_Type2_Level:Enable()
			end
			DWShengji_Type1_Info:SetText("")
			DWShengji_Type2_Info:SetText("")
		elseif msg1~="" then
			--µ¥ÊôÐÔµñÎÆ
			local strname1 = ScriptGlobal_Format("#{DWSJ_141202_57}",msg1)
			DWShengji_Type1_name:SetText(strname1)--"#cfff263"..
			--level
			local dwId,dwlevel = PlayerPackage:GetEquitDiaowenID(index)
			if dwlevel<=0 then return end;
			--10¼¶
			if dwlevel==10 then
				DWShengji_Type1_Level:ResetList()
				DWShengji_Type1_Level:AddTextItem("#{DWSJ_141202_6}" ,0)--?????
				DWShengji_Type1_Level:SetCurrentSelect(0);
				--DWShengji_Type1_Level:Disable()
			else
				DWShengji_Type1_Level:ResetList()
				DWShengji_Type1_Level:AddTextItem("#{DWSJ_141202_5}" ,0)--????
				for i=dwlevel+1,10 do
					DWShengji_Type1_Level:AddTextItem(tostring(i) ,i)
				end
				DWShengji_Type1_Level:SetCurrentSelect(0);
				--DWShengji_Type1_Level:Enable()

				DWShengji_Type1_Info:SetText("")
			end
		end

		--Çå³ýÐèÒª½ð²ÏË¿ÐÅÏ¢
		DWShengji_JCSneed_Text:SetText("")
		
		DWShengji_OK:Enable()

	else
		DWShengji_Clear()
	end
end

--=========================================================
-- È¡³ö´°¿ÚÄÚ·ÅÈëµÄÎïÆ·
--=========================================================
function DWShengji_Resume_DWInfo()
	if this:IsVisible() then
		DWShengji_Clear()
	end
end

--=========================================================
-- È·¶¨Ö´ÐÐ¹¦ÄÜ
--=========================================================
function DWShengji_OK_Clicked()
	-- °²È«Ê±¼ä
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{DWSJ_141202_20}")
		return
	end
--	--- ½ÇÉ«µ±Ç°Î´´¦ÓÚÈ«³ÁÃÔ»ò°ë³ÁÃÔ×´Ì¬£»
--	if IsInFatigueState() <= 0 then
--		PushDebugMessage( "#{GY_120202_33}" )
--		return
--	end
	-- ¶þ¼¶ÃÜÂë µç»°ÃÜ±£¼ì²é
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	if g_DWShengji_Item==-1 then
		PushDebugMessage("#{DWSJ_141202_21}")
		return
	end
	--ÊÇ·ñÓÐµñÎÆ
	-- ÅÐ¶ÏÎïÆ·ÊÇ·ñÎªÊ´¿ÌÁËÒ»¸öµñÎÆµÄ×°±¸
	local IsHaveDiaowen = LifeAbility:IsEquipHaveDiaowen(g_DWShengji_Item)
	local IsHaveDiaowenEx = PlayerPackage:IsEquipHaveDiaowenEx(g_DWShengji_Item)
	--Ô­ÔòÉÏ¿ÉÒÔÉý¼¶µÚÒ»¸ö£¬Ò²¿ÉÒÔÉý¼¶µÚ¶þ¸ö£¬Ò²¿ÉÒÔÍ¬Ê±Éý¼¶µÚÒ»µÚ¶þ¸ö£»µ«ÊÇµ«Éý¼¶µÚ¶þ¸öµÄÊ±ºò£¬Òª¼ì²âµÚÒ»¸öÉÏÃæÓÐµñÎÆ
	if IsHaveDiaowen~=1 then
		PushDebugMessage("#{DWSJ_141202_21}")
		return
	end
	
	
	

	--µñÎÆÊÇ·ñÂú¼¶
	local ret = PlayerPackage:CanEquipDiaowen_Enchase(g_DWShengji_Item)
	local retEx = PlayerPackage:CanEquipDiaowen_EnchaseEx(g_DWShengji_Item)
	if ret == -1 then
		-- ·Ç×°±¸
		PushDebugMessage("#{DWSJ_141202_21}")
		return
	end
	if ret == -2 then
		-- ²»ÊÇÒ»¸öÒÑ¾­Ê´¿ÌÁËµñÎÆµÄ×°±¸
		PushDebugMessage("#{DWSJ_141202_21}")
		return
	end
	if ret == -3 and retEx == -3 then
		--Âú¼¶
		PushDebugMessage("#{DWSJ_141202_22}")
		return
	end
	
	if IsHaveDiaowenEx~=1 and ret == -3 then
		PushDebugMessage("#{DWSJ_141202_22}")
		return
	end
	--µñÎÆµÄµ±Ç°µÈ¼¶
	local dwId,dwlevel = PlayerPackage:GetEquitDiaowenID(g_DWShengji_Item)
	local dwIdEx,dwlevelEx = PlayerPackage:GetEquitDiaowenIDEx(g_DWShengji_Item)
	--Ñ¡ÔñµÈ¼¶
	local sToLevelSel,iToLevelSel =  DWShengji_Type1_Level:GetCurrentSelect()
	local sToLevelSelEx,iToLevelSelEx =  DWShengji_Type2_Level:GetCurrentSelect()
	if iToLevelSelEx>0 and IsHaveDiaowenEx~=1 then--2??????????2???
		return
	end
	if iToLevelSel<=0 and iToLevelSelEx<=0 then--???????
		PushDebugMessage("#{DWSJ_141202_23}")
		return
	end
	if iToLevelSel>0 and iToLevelSelEx>0 then
		--Éý¼¶Á½¸ö
		if iToLevelSel<=dwlevel or iToLevelSelEx<=dwlevelEx then
			PushDebugMessage("#{DWSJ_141202_24}")
			return
		end
	elseif iToLevelSel>0 then
		--Éý¼¶1ºÅµñÎÆ
		if iToLevelSel<=dwlevel then
			PushDebugMessage("#{DWSJ_141202_24}")
			return
		end
	elseif iToLevelSelEx>0 then
		--Éý¼¶2ºÅµñÎÆ
		if iToLevelSelEx<=dwlevelEx then
			PushDebugMessage("#{DWSJ_141202_24}")
			return
		end
	end
	
	--require for jcs count
	local requireJCS1,newDWID1=PlayerPackage:GetReqMatforEquipDWLevelUp1(g_DWShengji_Item,iToLevelSel)--??1?2????
	local requireJCS2,newDWID2=PlayerPackage:GetReqMatforEquipDWLevelUp2(g_DWShengji_Item,iToLevelSelEx)--??1?2????	--??????????????
	if requireJCS1<=0 and requireJCS2<=0 then
		return
	end
	local requireJCS=requireJCS1+requireJCS2
	--Ìõ¼þ¼ì²â£¬²»Çø·ÖÊÇ·ñË«¼«µñÎÆ
	--ÌØÀýÖ®×°±¸°ó¶¨Óë·ñ
	--×°±¸ÊÇ·ñ°ó¶¨
	local equipBindState = PlayerPackage:GetItemBindStatusByIndex(g_DWShengji_Item)
	if equipBindState~=1 then
		--·Ç°ó¶¨µÄ½ð²ÏË¿¹»·ñ
		--ÅÐ¶ÏÍæ¼Ò±³°üÄÚÎ´Ëø¶¨µÄ·Ç°ó¶¨µÄ½ð²ÏË¿ÊýÁ¿ÊÇ·ñ´óÓÚµÈÓÚ±¾´ÎÉý¼¶ËùÐèÒªµÄ½ð²ÏË¿ÊýÁ¿
		local unbindNumInBag = 0		-- ??????????
		for i, tbIndex in ipairs(g_DWQIANGHUA_UnbindItem) do
			unbindNumInBag = unbindNumInBag + PlayerPackage:CountAvailableItemByIDTable(tonumber(tbIndex))
		end
		if unbindNumInBag>=requireJCS then
			--¸ø·þÎñÆ÷¶Ë·¢°ü£¬Ö±½ÓÉý¼¶°É
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name("DoEquipDWLevelUp")
				Set_XSCRIPT_ScriptID(809272)
				Set_XSCRIPT_Parameter(0, g_DWShengji_Item)
				Set_XSCRIPT_Parameter(1, iToLevelSel)
				Set_XSCRIPT_Parameter(2, iToLevelSelEx)
				Set_XSCRIPT_Parameter(3, 1)
				Set_XSCRIPT_ParamCount(4)
			Send_XSCRIPT()
			return
		else
			--·Ç°ó¶¨µÄ½ð²ÏË¿²»¹»àÞ
			local equipTableIndex	= PlayerPackage : GetItemTableIndex( g_DWShengji_Item )
			--·Ç°ó¶¨ÖØÂ¥²»×ö°ó¶¨µÄ¶þ¼¶È·ÈÏ
			if IsUnbindChongLouEquip(equipTableIndex) == 1 then
				g_DWShengji_BindConfirmed=1
			end
			--°ó¶¨È·ÈÏ
			if g_DWShengji_BindConfirmed==0 then
				PushEvent( "BINDSURE_EQUIPDWLEVELUP", 0)
				return
			end
		end
	end

	local UserjcsCnt=0
	local UserBYBCnt=0
	local UserYBCnt=0
	--¸÷ÖÖ¹»²»£¿
	local toolNumInBag = 0		-- ??????????
	for i, tbIndex in ipairs(g_DWQIANGHUA_ToolItem) do
		toolNumInBag = toolNumInBag + PlayerPackage:CountAvailableItemByIDTable(tonumber(tbIndex))
	end
	--ÓµÓÐ°ó¶¨Ôª±¦
	local curBYB=Player:GetData("BIND_YUANBAO")
	local curYB=Player:GetData("YUANBAO")
	--Ôª±¦ 
	if toolNumInBag>=requireJCS then 
		--½ð²ÏË¿×ã¹» 
		UserjcsCnt=requireJCS 
	else 
		UserjcsCnt=toolNumInBag 
		local leftyuanbao=(requireJCS-UserjcsCnt)*35 
		if curYB>=leftyuanbao then 
			UserYBCnt=leftyuanbao 
		else 
			--Ç®²»¹»°¡ 
			PushDebugMessage("#{DWSJ_141202_33}")--?????????????
			return 
		end 
	end 
	--¼òµ¥Ð£ÑéÒ»ÏÂ
	if (UserjcsCnt*35+UserBYBCnt+UserYBCnt)~=requireJCS*35 then
		return
	end
	--ÊÇ·ñÑ¡ÔñÁË°ó¶¨Ôª±¦/Ôª±¦Ö§¸¶È·ÈÏ
	local SelectOK= string.lower( DWShengji_cost:GetProperty("Selected") )
	if SelectOK=="true" then
		if UserBYBCnt>0 or UserYBCnt>0 then
			--x809272_DoEquipDWLevelUp(sceneId, selfId, equipBagPos, mainDWLevelUpTo, assDWLevelUpTo, bUnBind)
			PushEvent( "CONSUMESURE_EQUIPDWLEVELUP",g_DWShengji_Item,iToLevelSel,iToLevelSelEx,requireJCS,UserjcsCnt,UserBYBCnt,UserYBCnt)
			return
		end
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DoEquipDWLevelUp")
		Set_XSCRIPT_ScriptID(809272)
		Set_XSCRIPT_Parameter(0, g_DWShengji_Item)
		Set_XSCRIPT_Parameter(1, iToLevelSel)
		Set_XSCRIPT_Parameter(2, iToLevelSelEx)
		Set_XSCRIPT_Parameter(3, 0)
		Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

function DWShengji_Type1_Changed()
	if g_DWShengji_Item==-1 then
		return
	end
	local sToLevelSel,iToLevelSel =  DWShengji_Type1_Level:GetCurrentSelect()
	local requireJCS1,newDWID1=PlayerPackage:GetReqMatforEquipDWLevelUp1(g_DWShengji_Item,iToLevelSel)--??1?2????
	local requireJCS2,newDWID2=PlayerPackage:GetReqMatforEquipDWLevelUp2(g_DWShengji_Item,-1)--??1?2????
	local attrnum=LifeAbility:GetDWAttrbyDWID(newDWID1)
	if attrnum>0 then
		--¸üÐÂÂÒÆß°ËÔãµÄ¶«Î÷
		local msg1,msg2= PlayerPackage:GetEquipDiaowen_Name(g_DWShengji_Item)
		local str = ScriptGlobal_Format("#{DWSJ_141202_59}",msg1,attrnum)
		DWShengji_Type1_Info:SetText(str)
	else
		DWShengji_Type1_Info:SetText("")
	end
	DWShengji_UpdateRequireMat()
end

function DWShengji_Type2_Changed()
	if g_DWShengji_Item==-1 then
		return
	end
	local sToLevelSel,iToLevelSel =  DWShengji_Type1_Level:GetCurrentSelect()
	local sToLevelSelEx,iToLevelSelEx =  DWShengji_Type2_Level:GetCurrentSelect()
	local requireJCS1,newDWID1=PlayerPackage:GetReqMatforEquipDWLevelUp1(g_DWShengji_Item,iToLevelSel)--??1?2????
	local requireJCS2,newDWID2=PlayerPackage:GetReqMatforEquipDWLevelUp2(g_DWShengji_Item,iToLevelSelEx)--??1?2????
	local attrnum=LifeAbility:GetDWAttrbyDWID(newDWID2)
	if attrnum>0 then
		local msg1,msg2= PlayerPackage:GetEquipDiaowen_Name(g_DWShengji_Item)
		local str = ScriptGlobal_Format("#{DWSJ_141202_59}",msg2,attrnum)
		DWShengji_Type2_Info:SetText(str)
	else
		DWShengji_Type2_Info:SetText("")
	end
	--¸üÐÂÐèÇó½ð²ÏË¿Á¿
	DWShengji_UpdateRequireMat()
end

function DWShengji_UpdateRequireMat()
	local sToLevelSel,iToLevelSel =  DWShengji_Type1_Level:GetCurrentSelect()
	local sToLevelSelEx,iToLevelSelEx =  DWShengji_Type2_Level:GetCurrentSelect()
	local requireJCS1,newDWID1=PlayerPackage:GetReqMatforEquipDWLevelUp1(g_DWShengji_Item,iToLevelSel)--??1?2????
	local requireJCS2,newDWID2=PlayerPackage:GetReqMatforEquipDWLevelUp2(g_DWShengji_Item,iToLevelSelEx)--??1?2????
	local cntTotal=requireJCS1+requireJCS2
	if cntTotal>0 then
		DWShengji_JCSneed_Text:SetText(cntTotal)
	end
end
--=========================================================
-- ¹Ø± ½çÃæ
--=========================================================
function DWShengji_Close()
	this:Hide()
	return
end

--=========================================================
-- ½çÃæÒþ²Ø
--=========================================================
function DWShengji_OnHiden()
	StopCareObject_DWShengji()
	DWShengji_Clear()
	return
end

--=========================================================
-- ¿ªÊ¼¹ØÐÄNPC£¬
-- ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨ â¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
-- Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BeginCareObject_DWShengji()
	this:CareObject(g_CaredNpc, 1, "DWShengji")
	return
end

--=========================================================
-- Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function StopCareObject_DWShengji()
	this:CareObject(g_CaredNpc, 0, "DWShengji")
	g_CaredNpc = -1
	return
end


function DWShengji_Frame_On_ResetPos()
  DWShengji_Frame:SetProperty("UnifiedPosition", g_DWShengji_Frame_UnifiedPosition);
end

function DWShengji_ItemBtnRBClicked()
	DWShengji_Resume_DWInfo()
end

function DWShengji_Type1_Leveltip_Click()
	if g_DWShengji_Item==-1 then
		PushDebugMessage("#{DWSJ_141202_54}")
	end
end

--´ò¿ªµñÎÆÇ¿»¯½çÃæ
function DWShengji_ChangeTabIndex()
	--²ÎÊý2:1-Ç¿»¯¡¢2-Éý¼¶
	if 1 == 1 then--2??????????2???
		return
	end
	PushEvent("DW_QHSJ_UI_CHANGE", 1,g_CaredNpc,DWShengji_Frame:GetProperty("UnifiedPosition"))
	DWShengji_Close()
end
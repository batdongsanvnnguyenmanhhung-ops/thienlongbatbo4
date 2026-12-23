--°µÆ÷½ð³áôáÓðÖØÏ´Á¬»÷¼¼ÄÜ½çÃæÂß¼­£¨¿Í»§¶Ë£©
--build 2019-7-9 19:46:26 åÐÒ£×Ó
local MAX_OBJ_DISTANCE = 3.0;
local objCared = -1;
local g_Object = -1;
local g_CommandType = 1
local g_Dark_Bag_Index = -1
local g_Mainitem = 10155008
local g_ToLingYuCost = 50000
local g_skillDes = {"#cfff263thß½ng minh nh¤t thÑc: Gia tång #G%s%%(+%s%%) #cfff263#G%s#cfff263","#cfff263thß½ng minh hai thÑc: Gia tång #G%s%%(+%s%%) #cfff263#G%s#cfff263","#cfff263thß½ng minh ba thÑc: Gia tång #G%s%%(+%s%%) #cfff263#G%s#cfff263","#cfff263thß½ng minh b¯n thÑc: Gia tång #G%s%%(+%s%%) #cfff263#G%s#cfff263","#cfff263thß½ng minh nåm thÑc: Gia tång #G%s%%(+%s%%) #cfff263#G%s#cfff263"}
local g_proDes = {"Bång Công ðánh", "Höa công", "Huy«n Công ðánh", "Ðµc Công ðánh", "Châm cÑu công kích"}
local g_skillState = 0
local g_LingYuQualData = 0
local g_AutoSkill_TimerID = -1
local g_AutoSkillCount = 0
local g_skillTable = {-1,-1,-1,-1,-1}

local g_icon_skilltype =
{
   [1] = "set:UIIcons image:Ice_Repellency_Normal",
   [2] = "set:UIIcons image:Fire_Repellency_Normal",
   [3] = "set:UIIcons image:Thunder_Repellency_Normal",
   [4] = "set:UIIcons image:Poison_Repellency_Normal",
   [5] = "set:UIIcons image:Hurt_Repellency_Normal",
}

function AnqiChongxi_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)
	this:RegisterEvent("UPDATE_ANQICHONGXI")
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("LYDARK_SKILL_REFRESH")
	this:RegisterEvent("DARK_SKILL_RECOIN_CONFIRM_OK")
	this:RegisterEvent("AQLY_FLASH_COMFIRMOK")
end

function AnqiChongxi_OnLoad()
	
	AnqiChongxi_List1:AddTextItem("#{AQJJ_160127_181}" ,0)
	AnqiChongxi_List1:AddTextItem("#{AQJJ_160127_182}" ,1)
	AnqiChongxi_List1:AddTextItem("#{AQJJ_160127_183}" ,2)
	AnqiChongxi_List1:AddTextItem("#{AQJJ_160127_184}" ,3)
	AnqiChongxi_List1:AddTextItem("#{AQJJ_160127_185}" ,4)
	AnqiChongxi_List1:AddTextItem("#{AQJJ_160127_198}" ,5)
	AnqiChongxi_List1:SetCurrentSelect(0)
		
	AnqiChongxi_Zidong:SetText("#{AQJJ_160127_186}")
		
	AnqiChongxi_querengoumaiBind:SetProperty("Selected", "True")
end

function AnqiChongxi_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 1000000025 and this:IsVisible()) then
		AnqiChongxi_Auto_ClickedOK()
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 8000342) then
		if g_AutoSkill_TimerID >= 0 then
			--¹Ø± °µÆ÷×Ô¶¯ÖØÏ´
			AnqiChongxi_CloseAutoFlash()
		end
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 8000343) then
		local str2, nIndex2 = AnqiChongxi_List1:GetCurrentSelect()
		PushEvent("UI_COMMAND",1000000024,nIndex2 - 1)
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 800034) then
		g_CommandType = Get_XParam_INT(0)
		
		if this:IsVisible() then									-- ???????????
			AnqiChongxi_Close()
		end

		objCared = -1;
		local tempID = Get_XParam_INT(1);
		objCared = DataPool : GetNPCIDByServerID(tempID);

		if objCared == -1 then
			PushDebugMessage("Dæ li®u b¤t thß¶ng, hãy thØ lÕi sau!")
			return
		end

		AnqiChongxi_BeginCareObject(objCared)

		
		if g_CommandType == 11 then
			AnqiChongxi_InitDlg()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if arg1 ~= nil then
			AnqiChongxi_Update(tonumber(arg1))
		end
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCared) then
			return
		end

		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			AnqiChongxi_Close()
		end
	elseif( (event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE") and this:IsVisible()) then
		AnqiChongxi_UpdateMoneyDisp()
	elseif(event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible())then
		if(tonumber(arg0) == 174) then
			AnqiChongxi_Resume()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 1000000022 and this:IsVisible()) then
		for i = 1,5 do
			g_skillTable[i] = tonumber(Get_XParam_INT(i - 1));
		end
		AnqiChongxi_UpdateSkillDesc()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 1000000023) then
		for i = 1,5 do
			g_skillTable[i] = 0;
		end
		AnqiChongxi_UpdateSkillDesc()
	elseif(event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
		if arg0 ~= nil then
			if (g_Dark_Bag_Index == tonumber(arg0)) then
				AnqiChongxi_UpdateSkillDesc()
			end
		end
	end
end

function AnqiChongxi_UpdateSkillDesc()
	local curDes1 = ""
	local curDes2 = ""
	local curDes3 = ""
	local curDes4 = ""
	local curDes5 = ""

	local curIcon1 = ""
	local curIcon2 = ""
	local curIcon3 = ""
	local curIcon4 = ""
	local curIcon5 = ""

	local reDes1 = ""
	local reDes2 = ""
	local reDes3 = ""
	local reDes4 = ""
	local reDes5 = ""

	local reIcon1 = ""
	local reIcon2 = ""
	local reIcon3 = ""
	local reIcon4 = ""
	local reIcon5 = ""

	local starAddPersent = 0
	local skillPersent,cuiduPersent = Lua_GetLYDarkStarAddDataInBag(g_LingYuQualData)
	if skillPersent ~= nil and skillPersent ~= -1 and cuiduPersent ~= nil and cuiduPersent ~= -1 then
		starAddPersent = skillPersent
	end
	if g_Dark_Bag_Index ~= -1 then
		local skid1,skid2,skid3,skid4,skid5 = PlayerPackage:GetLYDarkSkillType(g_Dark_Bag_Index)
		if skid1 > 0 and skid1 <= 5 then
			curDes1 = string.format(g_skillDes[1],10,starAddPersent,g_proDes[skid1])
			curIcon1 = g_icon_skilltype[skid1]
		end

		if skid2 > 0 and skid2 <= 5 then
			curDes2 = string.format(g_skillDes[2],12,starAddPersent,g_proDes[skid2])
			curIcon2 = g_icon_skilltype[skid2]
		end

		if skid3 > 0 and skid3 <= 5 then
			curDes3 = string.format(g_skillDes[3],15,starAddPersent,g_proDes[skid3])
			curIcon3 = g_icon_skilltype[skid3]
		end

		if skid4 > 0 and skid4 <= 5 then
			curDes4 = string.format(g_skillDes[4],20,starAddPersent,g_proDes[skid4])
			curIcon4 = g_icon_skilltype[skid4]
		end

		if skid5 > 0 and skid5 <= 5 then
			curDes5 = string.format(g_skillDes[5],30,starAddPersent,g_proDes[skid5])
			curIcon5 = g_icon_skilltype[skid5]
		end

		local rskid1,rskid2,rskid3,rskid4,rskid5 = Lua_GetLYDarkFreashSkillType(g_Dark_Bag_Index)
		--PushDebugMessage("" .. rskid1 .. "," .. rskid2 .. "," .. rskid3 .. "," .. rskid4 .. ","  .. rskid5)
		if rskid1 > 0 and rskid1 <= 5 then
			reDes1 = string.format(g_skillDes[1],10,starAddPersent,g_proDes[rskid1])
			reIcon1 = g_icon_skilltype[rskid1]
		end

		if rskid2 > 0 and rskid2 <= 5 then
			reDes2 = string.format(g_skillDes[2],12,starAddPersent,g_proDes[rskid2])
			reIcon2 = g_icon_skilltype[rskid2]
		end

		if rskid3 > 0 and rskid3 <= 5 then
			reDes3 = string.format(g_skillDes[3],15,starAddPersent,g_proDes[rskid3])
			reIcon3 = g_icon_skilltype[rskid3]
		end

		if rskid4 > 0 and rskid4 <= 5 then
			reDes4 = string.format(g_skillDes[4],20,starAddPersent,g_proDes[rskid4])
			reIcon4 = g_icon_skilltype[rskid4]
		end

		if rskid5 > 0 and rskid5 <= 5 then
			reDes5 = string.format(g_skillDes[5],30,starAddPersent,g_proDes[rskid5])
			reIcon5 = g_icon_skilltype[rskid5]
		end
		if rskid1 > 0 and rskid1 <= 5 and
			rskid2 > 0 and rskid2 <= 5 and
			rskid3 > 0 and rskid3 <= 5 and
			rskid4 > 0 and rskid4 <= 5 and
			rskid5 > 0 and rskid5 <= 5 then
			AnqiChongxi_Frame_Button:Enable()
			g_skillState = 1
		else
			AnqiChongxi_Frame_Button:Disable()
			g_skillState = 0
		end

	end
	AnqiChongxi_Frame_Bk1_Text1_2 : SetText(curDes1)
	AnqiChongxi_Frame_Bk1_Text1_3 : SetText(curDes2)
	AnqiChongxi_Frame_Bk1_Text1_4 : SetText(curDes3)
	AnqiChongxi_Frame_Bk1_Text1_5 : SetText(curDes4)
	AnqiChongxi_Frame_Bk1_Text1_6 : SetText(curDes5)

	AnqiChongxi_Frame_Bk2_Text1_2 : SetText(reDes1)
	AnqiChongxi_Frame_Bk2_Text1_3 : SetText(reDes2)
	AnqiChongxi_Frame_Bk2_Text1_4 : SetText(reDes3)
	AnqiChongxi_Frame_Bk2_Text1_5 : SetText(reDes4)
	AnqiChongxi_Frame_Bk2_Text1_6 : SetText(reDes5)

	--Í¼±ê
	AnqiChongxi_Frame_Bk1_Btn1_1:SetProperty("Image", curIcon1)
	AnqiChongxi_Frame_Bk1_Btn2_1:SetProperty("Image", curIcon2)
	AnqiChongxi_Frame_Bk1_Btn3_1:SetProperty("Image", curIcon3)
	AnqiChongxi_Frame_Bk1_Btn4_1:SetProperty("Image", curIcon4)
	AnqiChongxi_Frame_Bk1_Btn5_1:SetProperty("Image", curIcon5)

	AnqiChongxi_Frame_Bk2_Btn1_1:SetProperty("Image", reIcon1)
	AnqiChongxi_Frame_Bk2_Btn2_1:SetProperty("Image", reIcon2)
	AnqiChongxi_Frame_Bk2_Btn3_1:SetProperty("Image", reIcon3)
	AnqiChongxi_Frame_Bk2_Btn4_1:SetProperty("Image", reIcon4)
	AnqiChongxi_Frame_Bk2_Btn5_1:SetProperty("Image", reIcon5)
end

function AnqiChongxi_UpdateMoneyDisp()
	if g_Dark_Bag_Index ~= -1 then
		local playerMoney = Player:GetData("MONEY");
		local playerMoneyJZ = Player:GetData("MONEY_JZ");
		AnqiChongxi_DemandMoney:SetProperty("MoneyNumber", g_ToLingYuCost);
		AnqiChongxi_SelfJiaozi:SetProperty("MoneyNumber", playerMoneyJZ);
		AnqiChongxi_SelfMoney:SetProperty("MoneyNumber", playerMoney);
	end
end

function AnqiChongxi_InitDlg()
	--ÖØÏ´°µÆ÷¼¼ÄÜ
	AnqiChongxi_Reset()
	AnqiChongxi_DemandMoney:SetProperty("MoneyNumber", 0)
	AnqiChongxi_SelfJiaozi:SetProperty("MoneyNumber", 0)
	AnqiChongxi_SelfMoney:SetProperty("MoneyNumber", 0)
	AnqiChongxi_querengoumaiBind:SetProperty("Selected", "True")
	this:Show()
end

--ÖØÏ´°´Å¥»Øµ÷
function AnqiChongxi_OK_Clicked()
	--ÇëÏÈ·ÅÈë°µÆ÷¡£
	if (g_Dark_Bag_Index == -1) then
		PushDebugMessage("#{CXYH_140813_16}")
		return
	end

	local EquipPoint = LifeAbility : Get_Equip_Point(g_Dark_Bag_Index)
	if (EquipPoint ~= 17) then
		PushDebugMessage("#{AQJJ_160127_47}")
		return
	end

	local sCheck = AnqiChongxi_querengoumaiBind : GetProperty("Selected")
	local nCheck = 0
	if sCheck == "False" or sCheck == "false" then
		nCheck = 0
	elseif sCheck == "True" or sCheck == "true" then
		nCheck = 1
	end
	--°µÆ÷ÖØÏ´
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("LingyuSkillReset")
		Set_XSCRIPT_ScriptID(900157)
		Set_XSCRIPT_Parameter(0,g_Dark_Bag_Index)
		Set_XSCRIPT_Parameter(1,nCheck)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--×Ô¶¯ÖØÏ´Ìõ¼þ»Øµ÷
function AnqiChongxi_LineChanged(ind)
	local str2, nIndex2 = AnqiChongxi_List1:GetCurrentSelect()
	
	if nIndex2 > 0 then
		AnqiChongxi_Zidong : Enable()
		AnqiChongxi_Zidong_Animate:Play(true)
	else
		AnqiChongxi_Zidong : Disable()
		AnqiChongxi_Zidong_Animate:Play(false)
	end
end

--×Ô¶¯ÖØÏ´°´Å¥»Øµ÷
function AnqiChongxi_Auto_Clicked()
	--ÇëÏÈ·ÅÈëÐèÒªÖØÏ´Á¬»÷¼¼ÄÜµÄ½ð³áôáÓð
	if (g_Dark_Bag_Index == -1) then
		PushDebugMessage("#{AQJJ_160127_180}")
		return
	end

	local EquipPoint = LifeAbility : Get_Equip_Point(g_Dark_Bag_Index)
	if (EquipPoint ~= 17) then
		PushDebugMessage("#{AQJJ_160127_180}")
		return
	end
	
	local str2, nIndex2 = AnqiChongxi_List1:GetCurrentSelect()
	if nIndex2 <= 0 then
		return
	end
	
	if g_AutoSkill_TimerID >= 0 then
		--¹Ø± °µÆ÷×Ô¶¯ÖØÏ´
		AnqiChongxi_CloseAutoFlash()
		PushDebugMessage("#{AQJJ_160127_196}")
	else
		--ÇëÇó×Ô¶¯ÖØÏ´
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("AskLingyuSkillAutoReset")
			Set_XSCRIPT_ScriptID(900157)
			Set_XSCRIPT_Parameter(0,g_Dark_Bag_Index)
			Set_XSCRIPT_Parameter(1,nIndex2 - 1)		--??????
			Set_XSCRIPT_Parameter(2,g_AutoSkillCount)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
	end
	
end

--×Ô¶¯ÖØÏ´¶þ´ÎÈ·ÈÏOK
function AnqiChongxi_Auto_ClickedOK()
	g_AutoSkill_TimerID = SetTimer("AnqiChongxi","AnqiChongxi_Auto_Timeproc()", 300)
	AnqiChongxi_Zidong:SetText("#{AQJJ_160127_187}")
	AnqiChongxi_List1 : Disable()
	AnqiChongxi_OK : Disable()
end

--×Ô¶¯ÖØÏ´proc
function AnqiChongxi_Auto_Timeproc()
	local str2, nIndex2 = AnqiChongxi_List1:GetCurrentSelect()
	if this:IsVisible() and nIndex2 > 0 then
		--°µÆ÷×Ô¶¯ÖØÏ´
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("LingyuSkillAutoReset")
			Set_XSCRIPT_ScriptID(900157)
			Set_XSCRIPT_Parameter(0,g_Dark_Bag_Index)
			Set_XSCRIPT_Parameter(1,nIndex2 - 1)		--??????
			Set_XSCRIPT_Parameter(2,g_AutoSkillCount)
			Set_XSCRIPT_ParamCount(3)
		Send_XSCRIPT()
		if g_AutoSkillCount <= 0 then
			g_AutoSkillCount = 1
		end
	else
		if g_AutoSkill_TimerID >= 0 then
			--¹Ø± °µÆ÷×Ô¶¯ÖØÏ´
			AnqiChongxi_CloseAutoFlash()
			PushDebugMessage("#{AQJJ_160127_196}")
		end
	end
end

--¹Ø± ½çÃæ°´Å¥»Øµ÷
function AnqiChongxi_CloseUI_Clicked()
	if g_Dark_Bag_Index ~= -1 and g_skillState == 1 then
		--¹Ø± ½çÃæÈ·ÈÏ
		PushEvent("DARK_SKILL_RECOIN_CONFIRM",g_Dark_Bag_Index,3)
		return
	end

	AnqiChongxi_Close()
end

--È¡Ïû°´Å¥»Øµ÷
function AnqiChongxi_Cancel_Clicked()
	if g_Dark_Bag_Index ~= -1 and g_skillState == 1 then
		--¹Ø± ½çÃæÈ·ÈÏ
		PushEvent("DARK_SKILL_RECOIN_CONFIRM",g_Dark_Bag_Index,3)
		return
	end
	AnqiChongxi_Close()
end

--±£´æÖØÏ´ºóµÄÐ§¹û°´Å¥»Øµ÷
function AnqiChongxi_Save_Clicked()
	--ÇëÏÈ·ÅÈë°µÆ÷¡£
	if (g_Dark_Bag_Index == -1) then
		PushDebugMessage("#{CXYH_140813_16}")
		return
	end

	local EquipPoint = LifeAbility : Get_Equip_Point(g_Dark_Bag_Index)
	if (EquipPoint ~= 17) then
		PushDebugMessage("#{AQJJ_160127_47}")
		return
	end

	--°µÆ÷ÖØÏ´±£´æ
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("LingyuSkillSave")
		Set_XSCRIPT_ScriptID(900157)
		Set_XSCRIPT_Parameter(0,g_Dark_Bag_Index)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--½çÃæHide»Øµ÷
function AnqiChongxi_Clear()
	AnqiChongxi_Reset()
	AnqiChongxi_StopCareObject()
end

--Ôª±¦È·ÈÏcheck»Øµ÷
function AnqiChongxi_BindClicked()
	local sCheck = AnqiChongxi_querengoumaiBind : GetProperty("Selected")

	if sCheck == "False" or sCheck == "false" then
	elseif sCheck == "True" or sCheck == "true" then
	end
	
end

function AnqiChongxi_Update(Item_index)
	local i_index = tonumber(Item_index)
	local theAction = EnumAction(i_index, "packageitem");

	if theAction:GetID() ~= 0 then
		if PlayerPackage : GetItemTableIndex( i_index ) ~= g_Mainitem then
			PushDebugMessage("#{AQJJ_160127_47}")
			return
		end

		if i_index == g_Dark_Bag_Index then
			return
		end
		
		if g_AutoSkill_TimerID > 0 then
			PushDebugMessage("#{AQJJ_160127_188}")
			return
		end
		g_LingYuQualData = PlayerPackage:GetLYDarkQual(i_index);
		--½çÃæÇå¿ 
		AnqiChongxi_Reset()
		--ÉèÖÃActionItem
		AnqiChongxi_Frame_Icon:SetActionItem(theAction:GetID());
		g_Dark_Bag_Index = i_index
		LifeAbility : Lock_Packet_Item(i_index,1)
		AnqiChongxi_OK:Enable()
		AnqiChongxi_List1 : Enable()
		AnqiChongxi_List1_Pic : SetToolTip("")
		AnqiChongxi_UpdateMoneyDisp()
		AnqiChongxi_UpdateSkillDesc()
	end

end

function AnqiChongxi_Reset()
	AnqiChongxi_Frame_Icon:SetActionItem(-1);
	LifeAbility : Lock_Packet_Item(g_Dark_Bag_Index,0);
	g_Dark_Bag_Index = -1
	AnqiChongxi_OK:Disable()
	AnqiChongxi_Frame_Button:Disable()
	AnqiChongxi_UpdateSkillDesc()
	g_skillState = 0
	g_skillTable = {-1,-1,-1,-1,-1}
	AnqiChongxi_List1:SetCurrentSelect(0)
	AnqiChongxi_List1 : Disable()
	AnqiChongxi_List1_Pic : SetToolTip("#{AQJJ_160127_180}")
	AnqiChongxi_Zidong : Disable()
	AnqiChongxi_Zidong_Animate:Play(false)
	if g_AutoSkill_TimerID >= 0 then
		AnqiChongxi_CloseAutoFlash()
	end
end

function Lua_GetLYDarkFreashSkillType()
	local rskid1,rskid2,rskid3,rskid4,rskid5 = 0,0,0,0,0
	rskid1 = g_skillTable[1]
	rskid2 = g_skillTable[2]
	rskid3 = g_skillTable[3]
	rskid4 = g_skillTable[4]
	rskid5 = g_skillTable[5]
	return rskid1,rskid2,rskid3,rskid4,rskid5
end

function AnqiChongxi_CloseAutoFlash()
	if g_AutoSkill_TimerID >= 0 then
		KillTimer(g_AutoSkill_TimerID)
		g_AutoSkill_TimerID = -1
		g_AutoSkillCount = 0
		AnqiChongxi_Zidong:SetText("#{AQJJ_160127_186}")
		AnqiChongxi_List1 : Enable()
		AnqiChongxi_OK : Enable()
	end
end

function AnqiChongxi_Close()
	AnqiChongxi_Reset()
	AnqiChongxi_StopCareObject()
	this:Hide()
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC
--=========================================================
function AnqiChongxi_BeginCareObject(objCaredId)
	if g_Object ~= -1 then
		this:CareObject(objCaredId, 0, "AnqiChongxi");
	end
	g_Object = objCaredId
	this:CareObject(g_Object, 1, "AnqiChongxi")
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function AnqiChongxi_StopCareObject()
	if g_Object ~= -1 then
		this:CareObject(g_Object, 0, "AnqiChongxi");
		g_Object = -1;
	end
end

--=========================================================
--½çÃæ×´Ì¬½ðÇ®ÏÔÊ¾Çå¿ 
--=========================================================
function AnqiChongxi_Resume()
	if g_AutoSkill_TimerID > 0 then
		PushDebugMessage("#{AQJJ_160127_188}")
		return
	end
	AnqiChongxi_Reset()
	AnqiChongxi_DemandMoney:SetProperty("MoneyNumber", 0)
	AnqiChongxi_SelfJiaozi:SetProperty("MoneyNumber", 0)
	AnqiChongxi_SelfMoney:SetProperty("MoneyNumber", 0)
end
--°µÆ÷½ð³áôáÓðÁ¶¶¾½çÃæÂß¼­£¨¿Í»§¶Ë£©
--build 2019-7-8 15:37:42 åÐÒ£×Ó
local MAX_OBJ_DISTANCE = 3.0
local objCared = -1
local g_Object = -1
local g_CommandType = 1
local g_Dark_Bag_Index = -1
local g_Dark_SelectPro = -1
local g_Dark_LianDuPro = -1
local g_Dark_LianDuValue = -1
local g_Mainitem = 10155008
local g_LingYuLianDuItem = {20800039,20800041,20800043}
local g_LingYuLanDuMaxValue = {10688,176,2175}
local g_LingYuProStr = {"#{equip_attr_attack_cold}","#{equip_attr_attack_fire}","#{equip_attr_attack_light}","#{equip_attr_attack_poison}"};
local g_LingYuQualData = 0

function AnqiLianDu_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("UNIT_MONEY")
	this:RegisterEvent("MONEYJZ_CHANGE")
	this:RegisterEvent("UPDATE_ANQILIANDU")
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX")
	this:RegisterEvent("LYDARK_LIANDU_REFRESH")
end

function AnqiLianDu_OnLoad()
end

function AnqiLianDu_OnEvent(event)
	if(event == "UI_COMMAND" and tonumber(arg0) == 800034) then
		
		if this:IsVisible() then
			AnqiLianDu_Close()
		end

		objCared = -1;
		local tempID = Get_XParam_INT(1);
		objCared = DataPool : GetNPCIDByServerID(tempID);

		if objCared == -1 then
			PushDebugMessage("Dæ li®u b¤t thß¶ng, hãy thØ lÕi sau!")
			return
		end
		
		AnqiLianDu_BeginCareObject(objCared)

		g_CommandType = Get_XParam_INT(0)
		if g_CommandType == 13 then
			AnqiLianDu_InitDlg()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if arg1~= nil then
			AnqiLianDu_Update(arg1)
		end
	elseif (event == "LYDARK_LIANDU_REFRESH" and this:IsVisible()) then
		if arg0 ~= nil and arg1 ~= nil then
			g_Dark_LianDuPro = tonumber(arg0)
			g_Dark_LianDuValue = tonumber(arg1)
		end
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCared) then
			return
		end

		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			AnqiLianDu_Close()
		end
	elseif( (event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE") and this:IsVisible()) then
		AnqiLianDu_UpdateMoneyDisp()
	elseif(event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible())then
		if(tonumber(arg0) == 177) then
			AnqiLianDu_Resume()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 800034881 and this:IsVisible()) then
		AnqiLianDu_UpdateProDes()
	end
end

function AnqiLianDu_UpdateMoneyDisp()
	if g_Dark_Bag_Index ~= -1 then
		local playerMoney = Player:GetData("MONEY");
		local playerMoneyJZ = Player:GetData("MONEY_JZ");
		AnqiLianDu_SelfJiaozi:SetProperty("MoneyNumber", playerMoneyJZ);
		AnqiLianDu_SelfMoney:SetProperty("MoneyNumber", playerMoney);
	end
end

function AnqiLianDu_InitDlg()
	AnqiLianDu_Reset()
	AnqiLianDu_DemandMoney:SetProperty("MoneyNumber", 0)
	AnqiLianDu_SelfJiaozi:SetProperty("MoneyNumber", 0)
	AnqiLianDu_SelfMoney:SetProperty("MoneyNumber", 0)
	this:Show()
end

--È·ÈÏ½ø½×°´Å¥»Øµ÷
function AnqiLianDu_OK_Clicked()
	--ÇëÏÈ·ÅÈë°µÆ÷¡£
	if (g_Dark_Bag_Index == -1) then
		PushDebugMessage("#{AQJJ_160127_93}")
		return
	end
	
	--ÇëÑ¡ÔñÖØÏ´ÀàÐÍ
	if (g_Dark_SelectPro == -1) then
		PushDebugMessage("#{AQJJ_160127_101}")
		return
	end

	local EquipPoint = LifeAbility : Get_Equip_Point(g_Dark_Bag_Index)
	if (EquipPoint ~= 17) then
		PushDebugMessage("#{AQJJ_160127_99}")
		return
	end
	
	--°µÆ÷Á¶¶¾
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("LingyuLianDu");
		Set_XSCRIPT_ScriptID(900157);
		Set_XSCRIPT_Parameter(0,g_Dark_Bag_Index)
		Set_XSCRIPT_Parameter(1,g_Dark_SelectPro)
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
end

--È¡Ïû°´Å¥»Øµ÷
function AnqiLianDu_Cancel_Clicked()
	AnqiLianDu_Close()
end

--¹Ø± ½çÃæ°´Å¥»Øµ÷
function AnqiLianDu_CloseUI_Clicked()
	AnqiLianDu_Close()
end

--Á¶¶¾ÊôÐÔÑ¡Ôñ°´Å¥»Øµ÷
function AnqiLianDu_ProSelect_Clicked(ind)
	if ind >= 0 and ind < 3 then
		g_Dark_SelectPro = ind
		local needItemCount,needJz = PlayerPackage:GetLYDarkLianduCostDataInBag(g_Dark_Bag_Index, g_Dark_SelectPro)
		if needItemCount == nil or needItemCount == -1 or needJz == nil or needJz == -1 then
			AnqiLianDu_Frame_NeedItem : SetText("")
			AnqiLianDu_DemandMoney:SetProperty("MoneyNumber", 0);
			return
		end
		local tips = string.format("#G%s#cfff263cái #G%s",needItemCount,PlayerPackage:GetItemName(g_LingYuLianDuItem[ind + 1]))
		AnqiLianDu_Frame_NeedItem : SetText(tips)
		AnqiLianDu_DemandMoney:SetProperty("MoneyNumber", needJz * 10000);
	end
end



--½çÃæHide»Øµ÷
function AnqiLianDu_Clear()
	AnqiLianDu_Reset()
	AnqiLianDu_StopCareObject()
end

function AnqiLianDu_Update(Item_index)
	local i_index = tonumber(Item_index)
	local theAction = EnumAction(i_index, "packageitem");

	if theAction:GetID() ~= 0 then
		
		if PlayerPackage : GetItemTableIndex( i_index ) ~= g_Mainitem then
			PushDebugMessage("#{AQJJ_160127_99}")
			return
		end
		
		--ÅÐ¶Ï½ð³áôáÓðÊÇ·ñ´â¶¾
		local addMaxHP,addPro,addHit,addProType = PlayerPackage:GetLYDarkCuiDuData(i_index)
		if addMaxHP <= 0 or addPro <= 0 or addHit <= 0  then
			PushDebugMessage("#{AQJJ_160127_151}")
			return
		end 
		
--		local qual = SuperTooltips:GetEquipQual();
--		if(qual ~= nil)then
--			g_LingYuQualData = tonumber(qual);
--		end
		g_LingYuQualData = PlayerPackage:GetLYDarkQual(i_index);
		
		if i_index == g_Dark_Bag_Index then
			return
		end

		--½çÃæÇå¿ 
		AnqiLianDu_Reset()
		--ÉèÖÃActionItem
		AnqiLianDu_Frame_Icon:SetActionItem(theAction:GetID());
		g_Dark_Bag_Index = i_index
		LifeAbility : Lock_Packet_Item(i_index,1)
		AnqiLianDu_OK:Enable()
		AnqiLianDu_UpdateMoneyDisp()
		
		AnqiLianDu_Frame_AttrFirst : Enable()
		AnqiLianDu_Frame_AttrSecond : Enable()
		AnqiLianDu_Frame_AttrThird : Enable()
		--¸üÐÂÃèÊö
		AnqiLianDu_UpdateProDes()
	end
end

function AnqiLianDu_UpdateProDes()
	if g_Dark_Bag_Index == -1 then
		return
	end

	local addMaxHP,addPro,addHit,addProType = PlayerPackage:GetLYDarkCuiDuData(g_Dark_Bag_Index)
	
	if addMaxHP <= 0 or addPro <= 0 or addHit <= 0  then
		return
	end
	
	local tip1 = string.format("#cfff263%s  +%s(cao nh¤t khä tång lên t¾i %s)","#{equip_attr_maxhp}",addMaxHP,g_LingYuLanDuMaxValue[1])
	local tip2 = string.format("#cfff263%s  +%s(cao nh¤t khä tång lên t¾i %s)",g_LingYuProStr[addProType + 1],addPro,g_LingYuLanDuMaxValue[2])
	local tip3 = string.format("#cfff263%s  +%s(cao nh¤t khä tång lên t¾i %s)","#{equip_attr_hit}",addHit,g_LingYuLanDuMaxValue[3])

	local tip4 = ""
	if g_Dark_LianDuValue >= 0 then
		tip4 = string.format("#cbf4c95? +%s",g_Dark_LianDuValue)
	end 
	
	--ÐÇ¼¶¼Ó³É
	local tip11 = ""
	local tip21 = ""
	local tip31 = ""
	local skillPersent,cuiduPersent = Lua_GetLYDarkStarAddDataInBag(g_LingYuQualData)
	if skillPersent ~= nil and skillPersent ~= -1 and cuiduPersent ~= nil and cuiduPersent ~= -1 then
		tip11 = string.format("#H+%s",math.ceil(addMaxHP * cuiduPersent / 100))
		tip21 = string.format("#H+%s",math.ceil(addPro * cuiduPersent / 100))
		tip31 = string.format("#H+%s",math.ceil(addHit * cuiduPersent / 100))
	end

	AnqiLianDu_Frame_AttrFirst : SetText(tip1)
	AnqiLianDu_Frame_AttrSecond : SetText(tip2)
	AnqiLianDu_Frame_AttrThird : SetText(tip3)
	
	if g_Dark_SelectPro < 0 or g_Dark_SelectPro >= 3 then
		return
	end
	local needItemCount,needJz = PlayerPackage:GetLYDarkLianduCostDataInBag(g_Dark_Bag_Index, g_Dark_SelectPro)
	if needItemCount == nil or needItemCount == -1 or needJz == nil or needJz == -1 then
		AnqiLianDu_Frame_NeedItem : SetText("")
		AnqiLianDu_DemandMoney:SetProperty("MoneyNumber", 0);
		return
	end
	local tips = string.format("#G%s#cfff263cái #G%s",needItemCount,PlayerPackage:GetItemName(g_LingYuLianDuItem[g_Dark_SelectPro + 1]))
	AnqiLianDu_Frame_NeedItem : SetText(tips)
	AnqiLianDu_DemandMoney:SetProperty("MoneyNumber", needJz * 10000);
end

function AnqiLianDu_Reset()
	AnqiLianDu_Frame_Icon:SetActionItem(-1);
	LifeAbility : Lock_Packet_Item(g_Dark_Bag_Index,0);
	g_Dark_Bag_Index = -1
	g_Dark_SelectPro = -1
	g_Dark_LianDuPro = -1
	g_Dark_LianDuValue = -1
	AnqiLianDu_OK:Disable()
	AnqiLianDu_Frame_NeedItem : SetText("")
	AnqiLianDu_Frame_AttrFirst : Disable()
	AnqiLianDu_Frame_AttrSecond : Disable()
	AnqiLianDu_Frame_AttrThird : Disable()
	AnqiLianDu_Frame_AttrFirst : SetCheck(0)
	AnqiLianDu_Frame_AttrSecond : SetCheck(0)
	AnqiLianDu_Frame_AttrThird : SetCheck(0)
	AnqiLianDu_Frame_AttrFirst : SetText("")
	AnqiLianDu_Frame_AttrSecond : SetText("")
	AnqiLianDu_Frame_AttrThird : SetText("")
	AnqiLianDu_DemandMoney:SetProperty("MoneyNumber", 0);
end

function AnqiLianDu_Close()
	AnqiLianDu_Reset()
	AnqiLianDu_StopCareObject()
	this:Hide()
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC
--=========================================================
function AnqiLianDu_BeginCareObject(objCaredId)
	if g_Object ~= -1 then
		this:CareObject(objCaredId, 0, "AnqiLianDu");
	end
	g_Object = objCaredId
	this:CareObject(g_Object, 1, "AnqiLianDu")
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function AnqiLianDu_StopCareObject()
	if g_Object ~= -1 then
		this:CareObject(g_Object, 0, "AnqiLianDu");
		g_Object = -1;
	end
end

function AnqiLianDu_Resume()
	AnqiLianDu_Reset()
	AnqiLianDu_DemandMoney:SetProperty("MoneyNumber", 0)
	AnqiLianDu_SelfJiaozi:SetProperty("MoneyNumber", 0)
	AnqiLianDu_SelfMoney:SetProperty("MoneyNumber", 0)			
end

function Lua_GetLYDarkSkillType()
	local skid1,skid2,skid3,skid4,skid5 = -1,-1,-1,-1,-1
	local nDarkData = DataPool:GetPlayerMission_DataRound(496);
	if nDarkData ~= 0 then
		local nTab = {}
		for i = 1,5 do
			nTab[i] = math.mod(math.floor(nDarkData/math.pow(10,(i - 1))),10)
		end
		skid1 = nTab[1] - 1
		skid2 = nTab[2] - 1
		skid3 = nTab[3] - 1
		skid4 = nTab[4] - 1
		skid5 = nTab[5] - 1
	end
	return skid1,skid2,skid3,skid4,skid5;
end

function Lua_GetLYDarkQual()
	return math.floor(DataPool:GetPlayerMission_DataRound(495)/10000000);
end

function Lua_GetLYDarkLianduCostDataInBag(nPos,nIndex)
	local needItemCount,needJz = 0,0
	local _,nLevel = Lua_GetDarkLYCuiDuLevelUp(nIndex + 1);
	local nCostData = {2,4,4,4,6,6,6,8,8,8,10,10,10,13,13,13,16,16,18,20,0}
	if nCostData[nLevel] ~= nil then
		needItemCount = nCostData[nLevel]
		needJz = nCostData[nLevel]
	end
	return needItemCount,needJz
end


function Lua_GetLYDarkStarAddDataInBag(nStarNum)
	local skillPersent,cuiduPersent = 0,0
	if nStarNum ~= nil and nStarNum >= 1 and nStarNum <= 9 then
		local nDarkStarAdd = {1,2,3,4,10,20,30,50,50};
		skillPersent = nDarkStarAdd[nStarNum]
		cuiduPersent = nDarkStarAdd[nStarNum]
	end
	return skillPersent,cuiduPersent
end

function Lua_GetDarkLYCuiDuLevelUp(nType)
	local nDarkLYCuiDuLevel = {
		{478,11,95},
		{638,16,125},
		{903,21,180},
		{1168,26,235},
		{1538,31,310},
		{1908,36,385},
		{2333,41,470},
		{2758,46,555},
		{3288,56,665},
		{10688,176,2175},
		{4398,76,895},
		{4978,86,1015},
		{5613,96,1145},
		{6248,106,1275},
		{6933,116,1415},
		{7618,126,1555},
		{8358,136,1705},
		{9098,146,1855},
		{9893,161,2015},
		{10688,176,2175},
	}
	if nType == nil or nType < 1 or nType > 3 then
		return -1;
	end
	local nRet = 0;
	local nLevel = 1;
	local nDarkData = DataPool:GetPlayerMission_DataRound(495);
	nLevel = math.mod(math.floor(nDarkData/(10 * math.pow(100,nType - 1))),100);
	if nLevel == 0 then
		nLevel = 1
	end
	if nLevel ~= nil and nDarkLYCuiDuLevel[nLevel][nType] ~= nil then
		nRet = nDarkLYCuiDuLevel[nLevel][nType];
	end
	return nRet,nLevel;
end
--°µÆ÷½ð³áôáÓð´â¶¾½çÃæÂß¼­£¨¿Í»§¶Ë£©
--build 2019-7-8 12:21:44 åÐÒ£×Ó
local MAX_OBJ_DISTANCE = 3.0
local objCared = -1
local g_Object = -1
local g_CommandType = 1
local g_Dark_Bag_Index = -1
local g_Mainitem = 10155008
local g_check = -1;--??????
local g_CuiduCost = {1000000,1000000}
local g_DarkJCLY_Element = {
	"#{AQJJ_160127_86}",
	"#{AQJJ_160127_87}",
	"#{AQJJ_160127_88}",
	"#{AQJJ_160127_89}",
}
local g_DarkJCLY_Element_2 = {
	"Bång Công ðánh",
	"Hoä Công ðánh",
	"Huy«n Công ðánh",
	"Ðµc Công ðánh",
}

function AnqiCuidu_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("UPDATE_ANQICUIDU")
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX")
end

function AnqiCuidu_OnLoad()
end

function AnqiCuidu_OnEvent(event)
	if(event == "UI_COMMAND" and tonumber(arg0) == 800034) then
		
		if this:IsVisible() then									-- ???????????
			AnqiCuidu_Close()
		end

		objCared = -1;
		local tempID = Get_XParam_INT(1);
		objCared = DataPool : GetNPCIDByServerID(tempID);

		if objCared == -1 then
			PushDebugMessage("Dæ li®u b¤t thß¶ng, hãy thØ lÕi sau!")
			return
		end
		
		AnqiCuidu_BeginCareObject(objCared)

		g_CommandType = Get_XParam_INT(0)
		if g_CommandType == 12 then
			AnqiCuidu_InitDlg()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if arg1~= nil then
			AnqiCuidu_Update(arg1)
		end
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= objCared) then
			return
		end

		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			AnqiCuidu_Close()
		end
	elseif(event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible())then
		if(tonumber(arg0) == 176) then
			AnqiCuidu_Resume()
		end
	elseif(event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
		if arg0 ~= nil then
			if (g_Dark_Bag_Index == tonumber(arg0)) then
				AnqiCuidu_Resume()
			end
		end
	end
end

function AnqiCuidu_InitDlg()
	--°µÆ÷´â¶¾
	AnqiCuidu_Reset()
	this:Show()
end

--´â¶¾°´Å¥»Øµ÷
function AnqiCuidu_OK_Clicked(index)
	if index < 0 or index > 3 then
		return
	end
	--ÇëÏÈ·ÅÈë°µÆ÷¡£
	if (g_Dark_Bag_Index == -1) then
		PushDebugMessage("#{CXYH_140813_16}")
		return
	end

	local EquipPoint = LifeAbility : Get_Equip_Point(g_Dark_Bag_Index)
	if (EquipPoint ~= 17) then
		PushDebugMessage("#{AQJJ_160127_77}")
		return
	end
	
	local nDarkData_A = DataPool:GetPlayerMission_DataRound(336);
	local nDarkElement = math.mod(nDarkData_A,10);
	if nDarkElement == 0 then
		local nElement = g_DarkJCLY_Element[index + 1]
		if g_check ~=1 then
			GameProduceLogin:GameLoginShowSystemInfo("    #cfff263các hÕ hay không #GXác nh§n #cfff263s¨ #G["..nElement.."] #cfff263tôi ðµc t¾i #GKim Sí Linh Vû #cfff263phía trên? Tôi ðµc thành công sau, #GKim Sí Linh Vû #cfff263s¨ nh§n ðßþc #GHuyªt Thßþng HÕn #cfff263, #G"..g_DarkJCLY_Element_2[index + 1].."#cfff263cùng #GM®nh Trung #cfff263. #r    Nªu các hÕ #Gxác nh§n #cfff263tôi ðµc, ði¬m ðánh #Gxác ð¸nh cái nút #cfff263sau lÕi ð® trình có th¬ hoàn thành tôi ðµc. #r    #GTi¬u nêu lên: Ðã tôi ðµc Kim Sí Linh Vû, khä tiêu phí #{_EXCHG1000000}ð±i m¾i s· tôi k¸ch ðµc, ð±i m¾i sau thuµc loÕi tính loÕi hình phát sinh biªn hóa, thuµc tính giá tr¸ bäo trì không thay ð±i.")
			g_check = 1;
			return
		end
		g_check = -1
	elseif nDarkElement >= 1 and nDarkElement <= 4 then
		local nElement = g_DarkJCLY_Element[nDarkElement]
		local nElement_New = g_DarkJCLY_Element[index + 1]
		if g_check ~=1 then
			GameProduceLogin:GameLoginShowSystemInfo("    #cfff263các hÕ xác nh§n phäi #GKim Sí Linh Vû #cfff263trß¾c m£t s· tôi #G["..nElement.."] #cfff263ð±i m¾i Vi #G["..nElement_New.."] #cfff263sao không? Sao không? Tôi ðµc thành công sau, Kim Sí Linh Vû s¨ nh§n ðßþc #GHuyªt Thßþng HÕn #cfff263, #G"..g_DarkJCLY_Element_2[index + 1].."#cfff263, #GM®nh Trung #cfff263, thä #Gthuµc tính tr¸ s¯ #cfff263s¨ không phát sinh #Ggì biªn hóa #cfff263. #r    Nªu #Gxác nh§n #cfff263tiªn hành ð±i m¾i, ði¬m ðánh #Gxác ð¸nh cái nút #cfff263sau lÕi ð® trình có th¬ hoàn thành.")
			g_check = 1;
			return
		end
		g_check = -1
	else
	end
	
	--°µÆ÷´â¶¾
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("LingyuCuiduConfim")
		Set_XSCRIPT_ScriptID(900157)
		Set_XSCRIPT_Parameter(0,g_Dark_Bag_Index)
		Set_XSCRIPT_Parameter(1,tonumber(index))
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--¹Ø± ½çÃæ°´Å¥»Øµ÷
function AnqiCuidu_CloseUI_Clicked()
	AnqiCuidu_Close()
end

--½çÃæHide»Øµ÷
function AnqiCuidu_Clear()
	AnqiCuidu_Reset()
	AnqiCuidu_StopCareObject()
end

function AnqiCuidu_Update(Item_index)
	local i_index = tonumber(Item_index)
	local theAction = EnumAction(i_index, "packageitem");

	if theAction:GetID() ~= 0 then
		if PlayerPackage : GetItemTableIndex( i_index ) ~= g_Mainitem then
			PushDebugMessage("#{AQJJ_160127_77}")
			return
		end
		
	
		if i_index == g_Dark_Bag_Index then
			return
		end

		--½çÃæÇå¿ 
		AnqiCuidu_Reset()
		--ÉèÖÃActionItem
		AnqiCuidu_Item:SetActionItem(theAction:GetID());
		g_Dark_Bag_Index = i_index
		LifeAbility : Lock_Packet_Item(i_index,1)
	end

end

function AnqiCuidu_Reset()
	AnqiCuidu_Item:SetActionItem(-1);
	LifeAbility : Lock_Packet_Item(g_Dark_Bag_Index,0);
	g_Dark_Bag_Index = -1
end

function AnqiCuidu_Close()
	AnqiCuidu_Reset()
	AnqiCuidu_StopCareObject()
	this:Hide()
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC
--=========================================================
function AnqiCuidu_BeginCareObject(objCaredId)
	if g_Object ~= -1 then
		this:CareObject(objCaredId, 0, "AnqiCuidu");
	end
	g_Object = objCaredId
	this:CareObject(g_Object, 1, "AnqiCuidu")
end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function AnqiCuidu_StopCareObject()
	if g_Object ~= -1 then
		this:CareObject(g_Object, 0, "AnqiCuidu");
		g_Object = -1;
	end
end

function AnqiCuidu_Resume()
	AnqiCuidu_Reset()		
end
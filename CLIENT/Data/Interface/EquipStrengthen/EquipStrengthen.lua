local Enchange_Item1 = -1;
local Enchange_Item2 = -1;
local g_Object = -1;
local QianghualuId = 30900045

local g_EquipStrengthen_Frame_UnifiedPosition;	
local g_EquipName = {
	[0]		={name = "Vû khí",sanhai = "Châm cÑu thß½ng t±n",qianhua = {10,15,21,30,44,70,93,135,195}},
	[1]		={name = "Mão",sanhai = "Châm cÑu giäm mi­n",qianhua = {20,30,42,60,88,140,186,270,390}},
	[2]		={name = "Y Phøc",sanhai = "Châm cÑu giäm mi­n",qianhua = {10,15,21,30,44,70,93,135,195}},
	[3]		={name = "Hµ Thü",sanhai = "Châm cÑu giäm mi­n",qianhua = {20,30,42,60,88,140,186,270,390}},
	[4]		={name = "Hài"  ,sanhai = "Châm cÑu giäm mi­n",qianhua = {20,30,42,60,88,140,186,270,390}},
	[5]		={name = "Yêu Ðai",sanhai = "Châm cÑu giäm mi­n",qianhua = {20,30,42,60,88,140,186,270,390}},
	[6]		={name = "Gi¾i Chï",sanhai = "Châm cÑu thß½ng t±n",qianhua = {20,30,42,60,88,140,186,270,390}},
	[7]	        ={name = "HÕng Liên",sanhai = "Châm cÑu thß½ng t±n",qianhua = {20,30,42,60,88,140,186,270,390}},
	[8]	        ={name = "Gi¾i Chï",sanhai = "Châm cÑu thß½ng t±n",qianhua = {20,30,42,60,88,140,186,270,390}},   
	[9]	        ={name = "Hµ Phù",sanhai = "Châm cÑu thß½ng t±n",qianhua = {20,30,42,60,88,140,186,270,390}},
    [10]	        ={name = "L®nh Bài",sanhai = "Châm cÑu thß½ng t±n",qianhua = {20,30,42,60,88,140,186,270,390}},   	
	[12]            ={name = "Hµ Phù",sanhai = "Châm cÑu thß½ng t±n",qianhua = {20,30,42,60,88,140,186,270,390}},   
	[14]         	={name = "Hµ Uy¬n",sanhai = "Châm cÑu thß½ng t±n",qianhua = {20,30,42,60,88,140,186,270,390}},     
	[15]            ={name = "Hµ Kiên",sanhai = "Châm cÑu giäm mi­n",qianhua = {20,30,42,60,88,140,186,270,390}},
	[17]            ={name = "Ám Khí",sanhai = "Châm cÑu thß½ng t±n",qianhua = {10,15,21,30,44,70,93,135,195}},
	[21]            ={name = "Hào Hi®p ?n",sanhai = "Châm cÑu thß½ng t±n",qianhua = {10,15,21,30,44,70,93,135,195}},
	[23]            ={name = "Bí trong bäo kh¯",sanhai = "Châm cÑu thß½ng t±n",qianhua = {10,15,21,30,44,70,93,135,195}},
	}


	
local g_StrengthenLevel = {
[0] ={0,-1,7500},[1] ={0,-1,6000},[2] ={0,-1,5000},[3] ={0,-1,4500},[4] ={0,-1,3500},
[5] ={0,-1,3000},[6] ={0,-1,2000},[7] ={0,-1,1000},[8] ={0,-1,1000},[9] ={0,-1,1000},
[10] ={50,1,10000},[11] ={58,2,10000},[12] ={66,2,10000},[13] ={74,3,10000},[14] ={82,4,10000},
[15] ={90,4,10000},[16] ={98,5,10000},[17] ={106,1,10000},[18] ={114,1,10000},[19] ={122,1,10000},
[20] ={130,1,6666},[21] ={140,2,5000},[22] ={150,2,4000},[23] ={160,3,3333},[24] ={170,4,2857},
[25] ={180,4,2500},[26] ={190,4,2222},[27] ={200,5,2000},[28] ={210,5,1818},[29] ={220,6,1666},
[30] ={230,7,1250},[31] ={242,8,1111},[32] ={254,10,909},[33] ={266,12,714},[34] ={278,15,588},
[35] ={290,18,500},[36] ={302,20,434},[37] ={314,24,384},[38] ={326,27,344},[39] ={338,30,312},
[40] ={350,33,227},[41] ={365,45,212},[42] ={380,48,200},[43] ={395,50,188},[44] ={410,54,178},
[45] ={425,57,169},[46] ={440,60,161},[47] ={455,63,153},[48] ={470,66,147},[49] ={485,69,140},
[50] ={500,72,135},[51] ={518,75,129},[52] ={536,78,125},[53] ={554,80,120},[54] ={572,84,116},
[55] ={590,87,112},[56] ={608,90,108},[57] ={626,93,105},[58] ={644,96,102},[59] ={662,99,99},
[60] ={680,102,87},[61] ={700,115,83},[62] ={720,121,79},[63] ={740,127,70},[64] ={760,143,63},
[65] ={780,159,57},[66] ={800,176,52},[67] ={820,193,48},[68] ={840,209,45},[69] ={860,219,42},
[70] ={880,229,37},[71] ={902,239,37},[72] ={924,243,36},[73] ={946,249,35},[74] ={968,252,34},
[75] ={990,265,34},[76] ={1012,270,33},[77] ={1034,278,32},[78] ={1056,285,32},[79] ={1078,290,31},
[80] ={1100,298,24},[81] ={1125,308,23},[82] ={1150,318,22},[83] ={1175,338,21},[84] ={1200,358,21},
[85] ={1225,378,20},[86] ={1250,398,19},[87] ={1275,428,19},[88] ={1300,468,18},[89] ={1325,498,18},
[90] ={1350,548,15},[91] ={1380,610,14},[92] ={1410,680,14},[93] ={1440,760,14},[94] ={1470,850,14},
[95] ={1500,950,14},[96] ={1530,980,13},[97] ={1560,1030,13},[98] ={1590,1070,13},[99] ={1620,1140,13},
[100] ={0,0,0},
}
function EquipStrengthen_PreLoad()

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("PUT_STENGTHEN_ITEM")
	this:RegisterEvent("PACKAGE_ITEM_CHANGED")
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("TAKE_STENGTHEN_ITEM")
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

end

function EquipStrengthen_OnLoad()

	g_EquipStrengthen_Frame_UnifiedPosition=EquipStrengthen_Frame:GetProperty("UnifiedPosition");
	EquipStrengthen_Info_Next2:SetText("");
	EquipStrengthen_Info14:SetText("");
	EquipStrengthen_Info11:SetText("");
	EquipStrengthen_Object2_Frame:SetProperty("Image", "set:CommonItem image:ActionBK")
end

function EquipStrengthen_OnEvent(event)
	if ( event == "UI_COMMAND" ) then
		if tonumber(arg0) == 20211025 then
			EquipStrengthen_Update(Get_XParam_INT(0))
			return
		end
		if tonumber(arg0) == 120211025 then
			EquipStrengthen_UpdateSunss(Get_XParam_INT(0))
			return
		end
		if tonumber(arg0) == 1002 then
			EquipStrengthen_GradeText:Hide()
			EquipStrengthen_Grade:Hide()
			EquipStrengthen_Quick_Up:Show()
			EquipStrengthen_Quick_Up_Animate:Hide()
			EquipStrengthen_Clear();
			Init_EquipStrengthen_Frame();
			objCared = -1
			local xx = Get_XParam_INT(0);
			objCared = DataPool : GetNPCIDByServerID(xx);
			if tonumber(objCared)==nil or  tonumber(objCared)== -1 then
				PushDebugMessage("Dæ li®u máy chü có v¤n ð«");
				return;
			end
			this:Show();
			BeginCareObject_EquipStrengthen(objCared);
		end
	elseif  ( event == "PUT_STENGTHEN_ITEM" ) then
		if arg0~= nil then
			if this:IsVisible() then
				EquipStrengthen_Update(arg0);
			else	
				PushEvent("UI_COMMAND",tonumber(g_StrengthenLevel[100][4]),tonumber(arg0))
				return
			end
		end
		local playerMoney = Player:GetData("MONEY");
		EquipStrengthen_SelfMoney:SetProperty("MoneyNumber", playerMoney);
		EquipStrengthen_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ")); --zchw
	elseif	( event == "UNIT_MONEY" and this:IsVisible()) then
		EquipStrengthen_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		EquipStrengthen_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ")); --zchw
	elseif	( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible()) then
		if(tonumber(arg0) and PlayerPackage:GetItemTableIndex(tonumber(arg0)) == Enchange_Item2) then
			if(PlayerPackage:IsLock(tonumber(arg0)) == 1) then
				--pushsñ ki®n xØ lý msgbox
				LifeAbility:CloseStrengthMsgBox();
				return;
			end
		end
		if (Enchange_Item1 == tonumber(arg0)) then
			EquipStrengthen_Update(arg0);
		end
	elseif (event == "TAKE_STENGTHEN_ITEM") then
		EquipStrengthen_Clear();
		Init_EquipStrengthen_Frame();
		
	elseif (event == "ADJEST_UI_POS" ) then
		EquipStrengthen_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipStrengthen_Frame_On_ResetPos()
	end
end

function Init_EquipStrengthen_Frame()
	local playerMoney = Player:GetData("MONEY");
	EquipStrengthen_SelfMoney:SetProperty("MoneyNumber", playerMoney);
	EquipStrengthen_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ")); --zchw
	EquipStrengthen_Info2:Hide();
	------EquipStrengthen_Info6:Hide();
	EquipStrengthen_Info5:Hide();
	EquipStrengthen_Info8:Hide();
	EquipStrengthen_Info7:Hide();
	EquipStrengthen_Info9:Hide();
	EquipStrengthen_Info10:Show()
	------EquipStrengthen_Info11:Show()
	EquipStrengthen_Info12:Show()
	EquipStrengthen_Info14:Show()
	EquipStrengthen_Info15:Show()
	EquipStrengthen_Info16:Show()
	EquipStrengthen_Info17:Show()
	EquipStrengthen_Info_Next2:SetText("");
	EquipStrengthen_Info14:SetText("");
	EquipStrengthen_Info11:SetText("");
	EquipStrengthen_Object2_Frame:SetProperty("Image", "set:CommonItem image:ActionBK")

end

function BeginCareObject_EquipStrengthen(objCared)
	g_Object = objCared;
	this:CareObject(tonumber(g_Object), 1, "EquipStrengthen");
end
function EquipStrengthen_UpdateSunss(Enchance)
	local StrongLevel = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item1);
	EquipStrengthen_Info5:SetText("")
	EquipStrengthen_Info11:SetText("");
	if tonumber(StrongLevel) > 99 then
		StrongLevel = 99
	elseif tonumber(StrongLevel) < 0 then
		StrongLevel = 0
	else
		StrongLevel = tonumber(StrongLevel)
	end
	local nextrate1str = string.format("%.2f", Enchance*g_StrengthenLevel[StrongLevel][3]/100)  
	local EnhanceNum = math.ceil(10000/g_StrengthenLevel[StrongLevel][3])
	local sengyunum = EnhanceNum - Enchance          
	EquipStrengthen_Info5:SetText(""..tonumber(Property).."%");
	EquipStrengthen_Info11:SetText("#cfff263"..sengyunum.."");
	local theAction = EnumAction(Enchange_Item1, "packageitem");
	EquipStrengthen_Object1:SetActionItem(theAction:GetID());		
end
function EquipStrengthen_Update(Item_index)
	local i_index = tonumber(Item_index)
	local theAction = EnumAction(i_index, "packageitem");
	local NeedMoney
	local Property
	EquipStrengthen_Info_Next2:SetText("");
	EquipStrengthen_Info14:SetText("");
	EquipStrengthen_Info11:SetText("");
	EquipStrengthen_Object2_Frame:SetProperty("Image", "set:CommonItem image:ActionBK")
	if theAction:GetID() ~= 0 then
			local EquipPoint = LifeAbility : Get_Equip_Point(i_index)
			
			if EquipPoint == 18 or EquipPoint == 16 then
				EquipStrengthen_Clear()
				PushDebugMessage("Không th¬ ð£t trang b¸ này vào")
				return
			end
			local nItemId = PlayerPackage : GetItemTableIndex(i_index)
			if nItemId < 10100000 or nItemId > 10999999  then
				EquipStrengthen_Clear()
				PushDebugMessage("Nên trang b¸ tÕm ch¯ng ðÞ hªt n±i trì cß¶ng hóa.")
				return
			end
			NeedMoney,Property = LifeAbility : Get_Equip_StrengthLevel(i_index);
			
			--BUG30523,alan,2007-12-29
			--s¨ trang b¸ kéo dài t¾i cß¶ng hóa cØa s± cùng m²i l¥n cß¶ng hóa kªt thúc ðô hµi thuyên chuy¬n thØ hàm s¯, C¤p 9 trang b¸ là không cho phép phóng t¾i cß¶ng hóa cØa s± Ðích, nhßng là cß¶ng hóa ðªn C¤p 9 khi
			--c¥n bi¬u hi®n C¤p 9 trang b¸ cß¶ng hóa kªt quä, n½i này dùng sÑc mÕnh hoá cØa s± v§t ph¦m cách hay không có v§t ph¦m ðªn phân bi®t này hai loÕi tình hình.
			--sau mµt tình hình hÕ c¤m dùng OKcái nút
			if(NeedMoney<=0 or tonumber(Property)==nil or tonumber(Property)<0) then
				if Enchange_Item1 ~= -1 then
					NeedMoney = 0
					EquipStrengthen_OK:Disable()
				else
					PushDebugMessage("ThØ trang b¸ không th¬ cß¶ng hóa.")
                    EquipStrengthen_Clear()
					return
				end
			else				
				local ret = EquipStrengthen_DoQuick_Up()
				if ret == 0 then
					EquipStrengthen_Quick_Up_Stop()
				end
			end
			
			if Enchange_Item1 ~= -1 then
				LifeAbility : Lock_Packet_Item(Enchange_Item1,0);
			end
			--pushsñ ki®n xØ lý msgbox
			local StrongLevel = LifeAbility:Get_Equip_CurStrengthLevel(i_index);
			LifeAbility:CloseStrengthMsgBox();
			EquipStrengthen_Info5:Show();
			if tonumber(StrongLevel) > 99 then
				StrongLevel = 99
			elseif tonumber(StrongLevel) < 0 then
				StrongLevel = 0
			end
			EquipStrengthen_Info5:SetText(""..tonumber(Property).."%");
			local Equip_Level = LifeAbility : Get_Equip_Level(i_index);
			EquipStrengthen_Object1:SetActionItem(theAction:GetID());
			local name,icon = LifeAbility : GetPrescr_Material(theAction:GetDefineID());
			icon = GetIconFullName(icon)
			EquipStrengthen_Object2_Frame:SetProperty("Image", icon)
			LifeAbility : Lock_Packet_Item(i_index,1);
			Enchange_Item1 = i_index
			EquipStrengthen_Money : SetProperty("MoneyNumber", tostring(NeedMoney));
			
			if(tonumber(StrongLevel)~=nil and tonumber(StrongLevel)>=0)then
				EquipStrengthen_Info2:Show();
				EquipStrengthen_Info14:Show();
				
				local nNowStrLevel = tonumber(StrongLevel)
				local nNextStrLevel = nNowStrLevel + 1
				local showtop = nNowStrLevel
				if  nNowStrLevel > 9 then
					nNowStrLevel = 9
				end
				if  nNextStrLevel > 9 then
					nNextStrLevel = 9
				end
				if showtop > 99 then
					showtop = 99
				elseif showtop < 0 then
					showtop = 0
				end
				if(tonumber(StrongLevel) < 9)then
					if tonumber(StrongLevel) == 0 then
						EquipStrengthen_Info14:SetText("#cfff263vô");
					else
						EquipStrengthen_Info14:SetText("#cfff263cß¶ng hóa c¤p b§c: "..tonumber(StrongLevel).."    #rTrø cµt thuµc tính: +"..g_EquipName[EquipPoint].qianhua[nNowStrLevel].."% " );
					end
					EquipStrengthen_Info11:SetText("#cfff263vô");
					EquipStrengthen_Info_Next2:SetText("#GCß¶ng hóa c¤p b§c: "..tonumber(StrongLevel+1).."    #r#WTrø cµt thuµc tính: +"..g_EquipName[EquipPoint].qianhua[nNextStrLevel].."% ");
				else
					EquipStrengthen_Info14:SetText("#cfff263cß¶ng hóa c¤p b§c: "..tonumber(StrongLevel).."    #rTrø cµt thuµc tính: +"..g_EquipName[EquipPoint].qianhua[nNowStrLevel].."% #r"..g_EquipName[EquipPoint].sanhai..": +"..g_StrengthenLevel[showtop][1].."");
					if showtop ~= 9 and showtop ~= 99 then
						local EnhanceNum = math.ceil(10000/g_StrengthenLevel[showtop][3])
						EquipStrengthen_Info11:SetText("#cfff263"..EnhanceNum);
					else
						EquipStrengthen_Info11:SetText("#cfff263vô");
					end
					if showtop ~= 99 then
						EquipStrengthen_Info_Next2:SetText("#GCß¶ng hóa c¤p b§c: "..tonumber(StrongLevel+1).."    #r#WTrø cµt thuµc tính: +"..g_EquipName[EquipPoint].qianhua[nNextStrLevel].."% #r#G"..g_EquipName[EquipPoint].sanhai..": +"..g_StrengthenLevel[showtop+1][1].."");
					else
						EquipStrengthen_Info_Next2:SetText("#GCß¶ng hóa ðã ðÕt t¾i cao nh¤t c¤p, không th¬ Tái thång c¤p");
					end
				end
			end

			local Equip_Level = LifeAbility : Get_Equip_Level(i_index);
			
			EquipStrengthen_Info8:Show();
			EquipStrengthen_Info7:Show();
			if Equip_Level < 40 and tonumber(StrongLevel) < 9 then
				Enchange_Item2 = 30900005;
				EquipStrengthen_Info7 : SetText("#G#{_ITEM30900005}")
			else
			if tonumber(StrongLevel) < 9 then
				Enchange_Item2 = 30900006;
				EquipStrengthen_Info7 : SetText("#G#{_ITEM30900006}#Who£c #G#{_ITEM30900045}")
			else
			    Enchange_Item2 = 38000571;
				EquipStrengthen_Info7 : SetText("#G#{_ITEM38000571}")
			    end	
			end
			EquipStrengthen_Info9:Show();
			
	else			
		return;
	end	
end

local EB_FREE_BIND = 0;				-- ?????
local EB_BINDED = 1;				-- ????
local	EB_GETUP_BIND =2			-- ????
local	EB_EQUIP_BIND =3			-- ????

function EquipStrengthen_Quick_Up_Click()
	
	if g_QuickUpState == 0 then
		--b¡t ð¥u mµt ki®n cß¶ng hóa
		EquipStrengthen_Buttons_Clickedd()
	elseif g_QuickUpState == 1 then
		--ðình chï mµt ki®n cß¶ng hóa
		EquipStrengthen_Quick_Up_Stop()
	end
end

function EquipStrengthen_Quick_Up_Timeproc()
	
	local ret = EquipStrengthen_DoQuick_Up()
	if ret == 0 then
		EquipStrengthen_Quick_Up_Stop()
	end

end

function EquipStrengthen_Quick_Up_Stop()
	EquipStrengthen_OK:Enable()
	KillTimer("EquipStrengthen_DoQuick_Up()")
	g_QuickUpState = 0;
	EquipStrengthen_Quick_Up:SetText("#GTñ ðµng cß¶ng hóa")
end

function EquipStrengthen_Buttons_Clickedd()
	EquipStrengthen_OK:Disable()
	g_QuickUpState = 1
	EquipStrengthen_Quick_Up:SetText("#GHüy bö tñ ðµng cß¶ng hóa")
	local ret = EquipStrengthen_DoQuick_Up()
	if ret == 0 then
		EquipStrengthen_Quick_Up_Stop()
		return
	end
	SetTimer("EquipStrengthen","EquipStrengthen_DoQuick_Up()", 100)
end

function EquipStrengthen_DoQuick_Up()
	--tñ ðµng cß¶ng hóa m²i l¥n ki¬m tra ðo lß¶ng nµi dung
	if g_QuickUpState ~= 1 then
		return 0
	end
	if Enchange_Item1 == -1 then
		PushDebugMessage("Xin ð¬ vào mµt cái trang b¸.")
		return 0
	end
	local StrongLevel = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item1);
	local index,BindState = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(Enchange_Item2));
	local index2,BindState2 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(38000572));

	--PushDebugMessage("xin ð¬ vào mµt cái trang b¸ 1. ")
 --trß¾c tìm cß¶ng hóa tinh hoa
	if index == -1 and Enchange_Item2 == 30900006 then
		local index1,BindState1 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(QianghualuId));
		--PushDebugMessage("xin ð¬ vào mµt cái trang b¸ 21. ")
		if(index1 == -1)then
			local str = "C¥n có #{_ITEM"..Enchange_Item2.."}ho£c #{_ITEM"..QianghualuId.."}";
		--PushDebugMessage("xin ð¬ vào mµt cái trang b¸ 321. ")
			PushDebugMessage(str);
			return 0
		end
		
		index = index1;
		BindState =BindState1;
		Enchange_Item2 = QianghualuId;
	end
	
	if(StrongLevel < 9)then
	if(index == -1)then
		local str =  "Khuyªt thiªu #{_ITEM"..Enchange_Item2.."}, ho£c là #{_ITEM"..Enchange_Item2.."}ðã thêm khóa.";
		PushDebugMessage(str);
		return 0
	end
	else
	local index1,BindState1 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(38000571));
	local index2,BindState2 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(38000572));
	if(index1 == -1 and index2 == -1 )then
	local	  Enchange_Item2 = 38000571;
		local str =  "Khuyªt thiªu #{_ITEM"..Enchange_Item2.."}, ho£c là ðã thêm khóa.";
		PushDebugMessage(str);
		return 0
	end
	
	end
	if(StrongLevel >= 99)then
		return 0
	end    	
	if index == -1 then
	   index = index2
	end
		
	if(BindState == EB_BINDED)then
		--nªu ðã buµc ð¸nh
		local tmp = PlayerPackage:GetItemBindStatusByIndex(Enchange_Item1);
		if(tmp == EB_BINDED)then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("FinishEnhance");
				Set_XSCRIPT_ScriptID(809262);
				Set_XSCRIPT_Parameter(0,Enchange_Item1);
				Set_XSCRIPT_Parameter(1,index);
				Set_XSCRIPT_ParamCount(2);
			Send_XSCRIPT();
		else
			local equip_index = PlayerPackage:GetItemTableIndex( Enchange_Item1 ); 
			--[khu¤t ngÕn 2010. 11. 24  Tân tång phi buµc ð¸nh Trùng Lâu dçy v§t ph¦m]
			
		end
	else	
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("FinishEnhance");
				Set_XSCRIPT_ScriptID(809262);
				Set_XSCRIPT_Parameter(0,Enchange_Item1);
				Set_XSCRIPT_Parameter(1,index);
				Set_XSCRIPT_ParamCount(2);
			Send_XSCRIPT();
		
	end
end	
	
	
function EquipStrengthen_Buttons_Clicked()
	if Enchange_Item1 == -1 then
		PushDebugMessage("Xin ð¬ vào mµt cái trang b¸.")
		return 0
	end
	local StrongLevel = LifeAbility:Get_Equip_CurStrengthLevel(Enchange_Item1);
	local index,BindState = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(Enchange_Item2));
	local index2,BindState2 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(38000572));

	--PushDebugMessage("xin ð¬ vào mµt cái trang b¸ 1. ")
	--trß¾c tìm cß¶ng hóa tinh hoa
	if index == -1 and Enchange_Item2 == 30900006 then
		local index1,BindState1 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(QianghualuId));
		if(index1 == -1)then
			local str = "C¥n có #{_ITEM"..Enchange_Item2.."}ho£c #{_ITEM"..QianghualuId.."}";
			PushDebugMessage(str);
			return 0
		end
		index = index1;
		BindState =BindState1;
		Enchange_Item2 = QianghualuId;
	end
	if(StrongLevel < 9)then
	if(index == -1)then
		local str =  "Khuyªt thiªu #{_ITEM"..Enchange_Item2.."}, ho£c là #{_ITEM"..Enchange_Item2.."}ðã thêm khóa.";
		PushDebugMessage(str);
		return 0
	end
	else
	local index1,BindState1 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(38000571));
	local index2,BindState2 = PlayerPackage:FindFirstBindedItemIdxByIDTable(tonumber(38000572));
	if(index1 == -1 and index2 == -1)then
		local Enchange_Item2 = 38000571;
		local str =  "Khuyªt thiªu #{_ITEM"..Enchange_Item2.."}, ho£c là ðã thêm khóa.";
		PushDebugMessage(str);
		return 0
	end
	
	
	end
		
	if(StrongLevel >= 99)then
		return 
	end	
	if index == -1 then
	   index = index2
	end    
	if(BindState == EB_BINDED)then
		--nªu ðã buµc ð¸nh
		local tmp = PlayerPackage:GetItemBindStatusByIndex(Enchange_Item1);
		if(tmp == EB_BINDED)then
			Clear_XSCRIPT();
				Set_XSCRIPT_Function_Name("FinishEnhance");
				Set_XSCRIPT_ScriptID(809262);
				Set_XSCRIPT_Parameter(0,Enchange_Item1);
				Set_XSCRIPT_Parameter(1,index);
				Set_XSCRIPT_ParamCount(2);
			Send_XSCRIPT();
		else
			local equip_index = PlayerPackage:GetItemTableIndex( Enchange_Item1 ); 
			--[khu¤t ngÕn 2010. 11. 24  Tân tång phi buµc ð¸nh Trùng Lâu dçy v§t ph¦m]
			
		end
	else	
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("FinishEnhance");
			Set_XSCRIPT_ScriptID(809262);
			Set_XSCRIPT_Parameter(0,Enchange_Item1);
			Set_XSCRIPT_Parameter(1,index);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
	end
end
-- nguyên bäo r¤t nhanh cß¶ng hóa
-- !!!reloadscript =EquipStrengthen
function EquipStrengthen_DoQuickQiangHuaByYB()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("DoQuickQiangHuaByYB")
		Set_XSCRIPT_ScriptID(809262)
		Set_XSCRIPT_Parameter(0, Enchange_Item1)
		Set_XSCRIPT_Parameter(1, 0)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end
function EquipStrengthen_Clear()
	if Enchange_Item1 ~= -1 then
		EquipStrengthen_Object1:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(Enchange_Item1,0);
		EquipStrengthen_Object2_Frame:SetProperty("Image", "set:CommonItem image:ActionBK")
		Enchange_Item1 = -1
		--pushsñ ki®n xØ lý msgbox
		LifeAbility:CloseStrengthMsgBox();
	end
		KillTimer("EquipStrengthen_DoQuick_Up()")
	Enchange_Item2 = -1
	EquipStrengthen_Money : SetProperty("MoneyNumber", 0)
end

function EquipStrengthen_OnHiden()
	EquipStrengthen_Object2_Frame:SetProperty("Image", "set:CommonItem image:ActionBK")
	EquipStrengthen_Clear();
end

function EquipStrengthen_Frame_On_ResetPos()
  EquipStrengthen_Frame:SetProperty("UnifiedPosition", g_EquipStrengthen_Frame_UnifiedPosition);
end
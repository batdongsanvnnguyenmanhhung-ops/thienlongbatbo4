-- Long Vån tång lên tinh c¤p m£t biên
--build 2019-7-24 9: 21: 28  Tiêu Dao TØ
local m_UI_NUM = 20110726
local m_ObjCared = -1
local m_Equip_Idx = -1

local UI_TYPE_STARUP	= 1 --??????????
local UI_TYPE_STARUP_FENGYANG	= 2 --???????

local TYPE_COMPOUND		= 1
local TYPE_STARUP		= 2
local TYPE_PRORESET		= 3

local m_UIType = 0
local m_needMoney = 0
local m_needConfirm = 1
local m_IsReady = 0
local m_Star = 0

local m_Money_COMPOUND = 10000			--???????1J

--tång lên tinh c¤p s· c¥n tài li®u 1 cùng tài li®u 2 idt±ng s¯ lßþng
local m_StuffId1 = -1
local m_StuffId2 = -1
local m_StuffNum1 = -1
local m_StuffNum2 = -1
local m_StuffName1 = ""
local m_StuffName2 = ""
local m_str1 = "#{LW_KVK_XML_12}"		--???????????
local m_str2 = "#{LW_KVK_XML_39}"		--?
local m_str3 = "#{LW_KVK_XML_40}"		--?
local m_str4 = "#{LW_KVK_XML_41}"		--?

local nCount_Have_Diji_bind = 0--???????
local nCount_Have_Diji = 0--???????
local nCount_Have_zhongJI_bind = 0--???????
local nCount_Have_zhongJI = 0--???????
local nCount_Have_gaoJI_bind = 0--????????
local nCount_Have_gaoJI = 0--????????
local nCount_Have_HuanSe_bind = 0;	-- ????????
local nCount_Have_HuanSe = 0;		-- ????????

local nCount_Have_YuLongSui_bind = 0
local nCount_Have_YuLongSui = 0

--khác nhau tinh c¤p s· c¥n tài li®u
local m_StarUpStuff = {
	[1] = { 20310176, 20310185 },
	[2] = { 20310176, 20310185 },
	[3] = { 20310176, 20310185 },
	[4] = { 20310176, 20310185 },
	[5] = { 20310176, 20310185, 20310177, 20310186, 20310178, 20310187, 20310179, 20310188 },--,???????
	[6] = { 20310176, 20310185, 20310178, 20310187, 20310179, 20310188 },--,?????
	[7] = { 20310176, 20310185, 20310179, 20310188 },--,????
	[8] = { 20310176, 20310185, 20310196, 20310197 },	-- ????
	[9]	= { 20310196, 20310197, },
}



--PreLoad
function LongwenStarUp_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_LW_STARUP")
	this:RegisterEvent("UNIT_MONEY",false);
	this:RegisterEvent("MONEYJZ_CHANGE",false);
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
	this:RegisterEvent("AFTER_UPDATE_LW_BIND_CONFIRM")
end

--OnLoad
function LongwenStarUp_OnLoad()
end

--OnEvent
function LongwenStarUp_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == m_UI_NUM) then

		LongwenStarUp_BeginCareObj( Get_XParam_INT(0) );
		m_UIType = Get_XParam_INT(1)
		--ðÕo cø s¯ lßþng thu hoÕch
		nCount_Have_Diji_bind = Get_XParam_INT(2)
		nCount_Have_Diji = Get_XParam_INT(3)
		nCount_Have_zhongJI_bind = Get_XParam_INT(4)
		nCount_Have_zhongJI = Get_XParam_INT(5)
		nCount_Have_gaoJI_bind = Get_XParam_INT(6)
		nCount_Have_gaoJI = Get_XParam_INT(7)
		nCount_Have_HuanSe_bind = Get_XParam_INT(8)
		nCount_Have_HuanSe = Get_XParam_INT(9)

		nCount_Have_YuLongSui_bind = Get_XParam_INT(10)
		nCount_Have_YuLongSui = Get_XParam_INT(11)
		--
		LongwenStarUp_Update(-1)
		LongwenStarUp_UICheck()
		this:Show();
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		--PushDebugMessage(arg1)
		if arg1 ~= nil then
			m_Star = tonumber(SuperTooltips:GetEquipQual())
			LongwenStarUp_Update(tonumber(arg1))
		end	
	elseif (event == "UPDATE_LW_STARUP" and this:IsVisible() ) then
		if m_UIType == UI_TYPE_STARUP or m_UIType == UI_TYPE_STARUP_FENGYANG then
			
			if arg0 ~= nil then
				LongwenStarUp_Update( tonumber(arg0) )
			end
		end
	elseif (event == "UNIT_MONEY" and this:IsVisible()) then
		LongwenStarUp_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));

	elseif (event == "MONEYJZ_CHANGE" and this:IsVisible()) then
		LongwenStarUp_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))

	elseif (event == "PACKAGE_ITEM_CHANGED_EX" and this:IsVisible()) then
		if arg0 ~= nil and tonumber(arg0) == m_Equip_Idx then
			LongwenStarUp_Item_Change(m_Equip_Idx)
		end

	elseif (event == "UI_COMMAND" and arg0 == "1000000056" and this:IsVisible()) then
		LongwenStarUp_OK_Clicked_Continue()
		
	end
end

--Update UI
function LongwenStarUp_Update(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then

		if m_UIType == UI_TYPE_STARUP then
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end
			local main_lv = m_Star
			if  main_lv ~= nil and main_lv >= 9 then
				PushDebugMessage("#{LW_KVK_110704_58}")  --??????????9?????????
				return
			end
		end

		if m_UIType == UI_TYPE_STARUP_FENGYANG then
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end
			local main_lv = m_Star
			if  main_lv ~= nil and main_lv >= 9 then
				PushDebugMessage("#{LW_KVK_110704_58}")  --??????????9?????????
				return
			end
		end

		if m_Equip_Idx ~= -1 then
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		end

		LongwenStarUp_Object:SetActionItem(theAction:GetID());
		LifeAbility : Lock_Packet_Item(itemIdx,1);
		m_Equip_Idx = itemIdx

	else
		LongwenStarUp_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end

	LongwenStarUp_UICheck();
end

--Item_Change
function LongwenStarUp_Item_Change(itemIdx)

	local theAction = EnumAction(itemIdx, "packageitem");
	if theAction:GetID() ~= 0 then
		if m_UIType == UI_TYPE_STARUP or m_UIType == UI_TYPE_STARUP_FENGYANG then
			if LifeAbility:Get_Equip_Point(itemIdx) ~= 9 then
				PushDebugMessage("#{LW_KVK_110704_07}") -- ?????????
				return
			end
		end
	else
		LongwenStarUp_Object:SetActionItem(-1);
		LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
		m_Equip_Idx = -1;
	end

	LongwenStarUp_UICheck();
end

--Care Obj
function LongwenStarUp_BeginCareObj(obj_id)

	m_ObjCared = DataPool : GetNPCIDByServerID(obj_id);
	this:CareObject(m_ObjCared, 1);
end

--OnOK
function LongwenStarUp_OK_Clicked()
	if m_Equip_Idx == -1 then
		return
	end
	
	if m_UIType == UI_TYPE_STARUP or m_UIType == UI_TYPE_STARUP_FENGYANG then

		local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")

		if m_needMoney ~= nil and m_needMoney > 0 and selfMoney < m_needMoney then
			PushDebugMessage("#{LW_KVK_110704_13}")  --???????????????????
			return
		end

		-- ki¬m tra buµc ðính ß¾c hu¯ng
		local nLevel = m_Star
		local nBindState = PlayerPackage:GetItemBindStatusByIndex(m_Equip_Idx)
		--th§t sñ là thái thái thái thái r¤t phi«n toái, loÕi này nêu lên phß½ng pháp, m² bµ v¸ ðau|yêu ðªn không ðßþc nha! !
		local isNeedConfirm = 0 --??????
		local isHaveUseTips = 0 --?????????????????

		local nCount_YLS,nCount_Need = Lua_GetLWStarRate(m_Star) --???????\?????????
		
		--cu¯i cùng sØ døng các c¤p b§c c¦u thä thiên tài s¯ lßþng
		local nCount_Use_Diji = 0
		local nCount_Use_Zhongji = 0
		local nCount_Use_Gaoji = 0


		--Ng÷c Long tùy s¯ lßþng
		if nCount_Have_YuLongSui_bind + nCount_Have_YuLongSui < nCount_YLS then
			--PushDebugMessage("#{LW_KVK_110704_21}")
			--return
		end

		if nLevel >= 5 then
			
			local nHave = 0
			if nLevel == 5 then
				nHave = nCount_Have_Diji_bind + nCount_Have_Diji + nCount_Have_zhongJI_bind + nCount_Have_zhongJI + nCount_Have_gaoJI_bind + nCount_Have_gaoJI
			end

			if nLevel == 6 then
				nHave = nCount_Have_zhongJI_bind + nCount_Have_zhongJI + nCount_Have_gaoJI_bind + nCount_Have_gaoJI
			end

			if nLevel == 7 then
				nHave = nCount_Have_gaoJI_bind + nCount_Have_gaoJI
			end

			if nLevel == 8 then
				nHave = nCount_Have_HuanSe_bind + nCount_Have_HuanSe
			end

			if nHave < nCount_Need then
			--	PushDebugMessage("#{LW_KVK_110704_21}")
			--	return
			end
		end


		if nBindState ~= 1 and m_StarUpStuff[nLevel] ~= nil then
			if nCount_Have_YuLongSui_bind > 0 then
				isNeedConfirm = 1
			end

			if isNeedConfirm == 0 then
				if nLevel == 5 then  -- 5-->6
					if nCount_Have_Diji_bind > 0 then
						isNeedConfirm = 1
					elseif nCount_Have_Diji < nCount_Need then--??????0???????????????
						local nRemian = nCount_Need - nCount_Have_Diji
						if nCount_Have_zhongJI_bind > 0 then --??????0
							isNeedConfirm = 1
						elseif nCount_Have_zhongJI < nRemian then--?????0????????????????
							if nCount_Have_gaoJI_bind > 0 then --????????0
								isNeedConfirm = 1
							end
						end
					end
				end

				if nLevel == 6 then ---6--->7
					if nCount_Have_zhongJI_bind > 0 then --??????0
						isNeedConfirm = 1
					elseif nCount_Have_zhongJI < nCount_Need then --??????0???????????????
						if nCount_Have_gaoJI_bind > 0 then
							isNeedConfirm = 1
						end
					end
				end

				if nLevel == 7 then   ----7--->8
					if nCount_Have_gaoJI_bind > 0 then
						isNeedConfirm = 1
					end
				end

				if nLevel == 8 then	---8---->9
					-- ðß½ng ngß¶i ch½i ð¬ vào Long Vån Vi 8tinh  Long Vån khi, ði¬m ðánh'xác ð¸nh'cái nút khi gia tång 8tinh  tång lên 9tinh  s· nhu tài li®u tính toán thao tác;
					if nCount_Have_HuanSe_bind > 0 then
						isNeedConfirm = 1
					end
				end
			end
		end

		--vì nêu lên tính toán cu¯i cùng sØ døng các c¦u thä thiên tài s¯ lßþng
		local nCount_Remain = 0
		local tmptmp = nCount_Have_Diji_bind + nCount_Have_Diji
		if nLevel == 5 then
			if tmptmp >= nCount_Need then
				nCount_Use_Diji = nCount_Need
				nCount_Remain = 0
			else
				nCount_Use_Diji = tmptmp
				nCount_Remain = nCount_Need - nCount_Use_Diji
			end

			if nCount_Remain > 0 then
				tmptmp = nCount_Have_zhongJI_bind + nCount_Have_zhongJI
				if tmptmp >= nCount_Remain then
					nCount_Use_Zhongji = nCount_Remain
					nCount_Remain = 0
				else
					nCount_Use_Zhongji = tmptmp
					nCount_Remain = nCount_Remain - tmptmp
				end
			end

			if nCount_Remain > 0 then
				tmptmp = nCount_Have_gaoJI_bind + nCount_Have_gaoJI
				if tmptmp >= nCount_Remain then
					nCount_Use_Gaoji = nCount_Remain
					nCount_Remain = 0
				else
					nCount_Remain = nCount_Remain - tmptmp
				end
			end

			if nCount_Use_Zhongji > 0 or nCount_Use_Gaoji > 0 then --????????
				isHaveUseTips = 1
			end
		end

		if nLevel == 6 then
			tmptmp = nCount_Have_zhongJI_bind + nCount_Have_zhongJI
			if tmptmp >= nCount_Need then
				nCount_Use_Zhongji = nCount_Need
				nCount_Remain = 0
			else
				nCount_Use_Zhongji = tmptmp
				nCount_Remain = nCount_Need - tmptmp
			end

			if nCount_Remain > 0 then
				tmptmp = nCount_Have_gaoJI_bind + nCount_Have_gaoJI
				if tmptmp >= nCount_Remain then
					nCount_Use_Gaoji = nCount_Remain
					nCount_Remain = 0
				else
					nCount_Remain = nCount_Remain - tmptmp
				end
			end

			if nCount_Use_Gaoji > 0 then --???????
				isHaveUseTips = 1
			end
		end

		if nCount_Remain > 0 then
			return --bug
		end

		local strtips = "#{LW_KVK_110704_84}"
		if nLevel == 5 then
			if isHaveUseTips == 1 then
				if isNeedConfirm == 1 then
					strtips = string.format("#cfff263trß¾c m£t Long Vån tång lên tinh c¤p s· c¥n #GS½ C¤p Câu Thiên Thái 30#cfff263 cái, tay nãi nµi S½ C¤p Câu Thiên Thái s¯ lßþng không ðü, s· kém chi s± c¥n Trung C¤p Câu Thiên Thái cùng Cao C¤p Câu Thiên Thái b± t«. #rtrß¾c m£t c¥n #GS½ C¤p Câu Thiên Thái %s#cfff263cái, #GTrung C¤p Câu Thiên Thái %s#cfff263cái, #GCao C¤p Câu Thiên Thái %s#cfff263cái. #rtång lên Long Vån tinh c¤p s¨ ßu tiên tiêu hao #Gbuµc ð¸nh tài li®u #cfff263, các hÕ tài li®u lan lý có buµc ð¸nh thång tinh tài li®u, thành công tång lên tinh c¤p sau, trß¾c m£t Long Vån cûng s¨ buµc ð¸nh; Nªu mu¯n bäo trì trß¾c m£t Long Vån không buµc ð¸nh thuµc tính, xin xác nh§n #Gtài li®u lan lý t¤t cä thång tinh tài li®u không buµc ð¸nh #cfff263. #rhay không xác nh§n tång lên?", tostring(nCount_Use_Diji), tostring(nCount_Use_Zhongji), tostring(nCount_Use_Gaoji))
				else
					strtips = string.format("#cfff263trß¾c m£t Long Vån tång lên tinh c¤p s· c¥n #GS½ C¤p Câu Thiên Thái 30#cfff263 cái, tay nãi nµi S½ C¤p Câu Thiên Thái s¯ lßþng không ðü, s· kém chi s± c¥n #GTrung C¤p Câu Thiên Thái #cfff263cùng #GCao C¤p Câu Thiên Thái #cfff263b± t«. #rtrß¾c m£t c¥n #GS½ C¤p Câu Thiên Thái %s#cfff263cái, #GTrung C¤p Câu Thiên Thái %s#cfff263cái, #GCao C¤p Câu Thiên Thái %s#cfff263cái. #rhay không xác nh§n tång lên?", tostring(nCount_Use_Diji), tostring(nCount_Use_Zhongji), tostring(nCount_Use_Gaoji))
				end
			end
		elseif nLevel == 6 then
			if isHaveUseTips == 1 then
				if isNeedConfirm == 1 then
					strtips = string.format("#cfff263trß¾c m£t Long Vån tång lên tinh c¤p s· c¥n #GTrung C¤p Câu Thiên Thái 60#cfff263 cái, tay nãi bên trong c¤p câu Thiên màu s¯ lßþng không ðü, s· kém chi s± c¥n Cao C¤p Câu Thiên Thái b± t«. #rtrß¾c m£t c¥n #GTrung C¤p Câu Thiên Thái %s#cfff263cái, #GCao C¤p Câu Thiên Thái %s#cfff263cái. #rtång lên Long Vån tinh c¤p s¨ ßu tiên tiêu hao #Gbuµc ð¸nh tài li®u #cfff263, các hÕ tài li®u lan lý có buµc ð¸nh thång tinh tài li®u, thành công tång lên tinh c¤p sau, trß¾c m£t Long Vån cûng s¨ buµc ð¸nh; Nªu mu¯n bäo trì trß¾c m£t Long Vån không buµc ð¸nh thuµc tính, xin xác nh§n #Gtài li®u lan lý t¤t cä thång tinh tài li®u không buµc ð¸nh #cfff263. #rhay không xác nh§n tång lên?", tostring(nCount_Use_Zhongji), tostring(nCount_Use_Gaoji))
				else
					strtips = string.format("#cfff263trß¾c m£t Long Vån tång lên tinh c¤p s· c¥n #GTrung C¤p Câu Thiên Thái 60#cfff263 cái, tay nãi bên trong c¤p câu Thiên màu s¯ lßþng không ðü, s· kém chi s± c¥n #GCao C¤p Câu Thiên Thái #cfff263b± t«. #rtrß¾c m£t c¥n #GTrung C¤p Câu Thiên Thái %s#cfff263cái #GCao C¤p Câu Thiên Thái %s#cfff263cái. #rhay không xác nh§n tång lên?", tostring(nCount_Use_Zhongji), tostring(nCount_Use_Gaoji))
				end
			end
		end
		if isNeedConfirm == 1 or isHaveUseTips == 1 then
			PushEvent("UI_COMMAND",1000000055, strtips)
		else
			LongwenStarUp_OK_Clicked_Continue()
		end
		
	end
end

--OnOK
function LongwenStarUp_OK_Clicked_Continue()
	if m_Equip_Idx == -1 then
		return
	end

	if m_UIType == UI_TYPE_STARUP or m_UIType == UI_TYPE_STARUP_FENGYANG then
		
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("Lw_Op_Do");
			Set_XSCRIPT_ScriptID(892003);
			Set_XSCRIPT_Parameter(0,TYPE_STARUP);
			Set_XSCRIPT_Parameter(1,m_Equip_Idx);
			Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
		
		-- thång c¤p Long Vån vçn ðang giæ lÕi · cØa s± nµi
		local tEquip_Idx = m_Equip_Idx
		local theAction = EnumAction(tEquip_Idx, "packageitem")
		if theAction:GetID() ~= 0 then
			LongwenStarUp_Object:SetActionItem(theAction:GetID());
			LifeAbility : Lock_Packet_Item(tEquip_Idx,1);
			m_Equip_Idx = tEquip_Idx
		else
			LongwenStarUp_Object:SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(m_Equip_Idx,0);
			m_Equip_Idx = -1
		end

	end
end


--Right button clicked
function LongwenStarUp_Resume_Equip()
	LongwenStarUp_Update(-1)
end


function LongwenStarUp_UICheck()
	LongwenStarUp_SelfMoney:SetProperty("MoneyNumber", Player:GetData("MONEY"))
	LongwenStarUp_SelfJiaozi:SetProperty("MoneyNumber", Player:GetData("MONEY_JZ"))
	LongwenStarUp_NeedMoney : SetProperty("MoneyNumber", 0)
	LongwenStarUp_OK:Disable()
	LongwenStarUp_Text2:SetText("")						-- ???

	local str = ""
	m_StuffId1 = -1
	m_StuffId2 = -1
	m_StuffNum1 = -1
	m_StuffNum2 = -1
	m_StuffName1 = ""
	m_StuffName2 = ""
	m_needMoney = 0

	if m_Equip_Idx ~= -1 then
		
		m_StuffNum1,m_StuffNum2,m_needMoney,m_StuffId1,m_StuffId2 = Lua_GetLWStarRate(m_Star)
		
		if m_StuffId1 ~= nil and m_StuffId1 > 0 then
			m_StuffName1 = PlayerPackage:GetItemName(m_StuffId1);
		end

		if m_StuffId2 ~= nil and m_StuffId2 > 0 then
			m_StuffName2 = PlayerPackage:GetItemName(m_StuffId2);
		end

		if m_StuffId1 ~= nil and m_StuffId2 ~= nil then
			if m_StuffId1 > 0 and m_StuffId2 > 0 then		--???????????????A10????B20??
				str = m_str1 .. m_StuffName1 .. "#cff0000" .. tostring(m_StuffNum1) .. m_str2 .. m_str3 .. m_StuffName2 .. "#cff0000" .. tostring(m_StuffNum2) .. m_str2
			elseif m_StuffId1 <= 0 and m_StuffId2 > 0 then
				str = m_str1 .. m_StuffName2 .. "#cff0000" .. tostring(m_StuffNum2) .. m_str2
			elseif m_StuffId1 > 0 and m_StuffId2 <= 0 then
				str = m_str1 .. m_StuffName1 .. "#cff0000" .. tostring(m_StuffNum1) .. m_str2
			elseif m_StuffId1 <= 0 and m_StuffId2 <= 0 then
				str = ""
			end
		else
			return
		end

		if m_needMoney ~= nil and m_needMoney >= 0 then
			LongwenStarUp_NeedMoney : SetProperty("MoneyNumber", m_needMoney)
		else
			return
		end

		LongwenStarUp_Text2:SetText(str)
		LongwenStarUp_OK:Enable()

	end
end
function LuaFnGetItemNameEx(nPos) --????????????????????
    local theAction = EnumAction(nPos, "packageitem")--GemMelting:UpdateProductAction(ItemID)
	if theAction:GetID() ~= 0 then		
		return theAction:GetName()
	else
		return ""
	end
end
--close & cancel
function LongwenStarUp_Close()
	this:Hide()
end

function LongwenStarUp_Cancel_Clicked()
	this:Hide()
end

--handle Hide Event
function LongwenStarUp_Frame_OnHiden()
	LongwenStarUp_Update(-1)
end

function Lua_GetLWStarRate(nStar)
	local nStarRate = {
		{11,1,20310176,20,-1,0,10000},
		{15,1,20310176,60,-1,0,10000},
		{22,1,20310176,120,-1,0,10000},
		{27,1,20310176,240,-1,0,10000},
		{36,1,20310176,400,20310177,30,10000},
		{49,1,20310176,400,20310178,60,10000},
		{65,1,20310176,400,20310179,120,10000},
		{90,-1,20310176,600,20310196,300,10000},
		{118,-1,-1,0,-1,0,0},
	}
	local nItemNum_1,nItemNum_2,nMoney,nItem_1,nItem_2 = 0,0,0,0,0
	if nStarRate[nStar] ~= nil then
		nItem_1 = nStarRate[nStar][3]
		nItemNum_1 = nStarRate[nStar][4]
		nItem_2 = nStarRate[nStar][5]
		nItemNum_2 = nStarRate[nStar][6]
		nMoney = nStarRate[nStar][7]
	end
	return nItemNum_1,nItemNum_2,nMoney,nItem_1,nItem_2
end


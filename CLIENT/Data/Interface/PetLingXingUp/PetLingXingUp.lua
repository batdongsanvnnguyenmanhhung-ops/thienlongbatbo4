local m_UI_NUM = 20090805	--??????

local m_PetIndex = -1
local m_ObjCared = -1
--linh tính 1-10 ti«n tài tiêu hao
local m_money = { 10000 , 12000 , 14400 ,17280 , 20736,  24883 , 29860 , 35832 ,42998 , 51598}

-- linh tính c¤p b§c ð¯i Ñng nguyên bäo
local m_YuanBaoCosts = {
	[0] = 86666,
	[1] = 86666,
	[2] = 86666,
	[3] = 86666,
	[4] = 86666,
	[5] = 86666,
	[6] = 86666,
	[7] = 86666,
	[8] = 86666,
	[9] = 86666,
}

function PetLingXingUp_PreLoad()
	this : RegisterEvent( "UI_COMMAND" )
	this : RegisterEvent( "REPLY_MISSION_PET" )						-- ???????????
	-- this : RegisterEvent( "UPDATE_PET_PAGE" )						-- ngß¶i ch½i trên ngß¶i trân thú s¯ li®u phát sinh biªn hóa, chính là gia tång mµt con trân thú
	this : RegisterEvent( "DELETE_PET" )							-- ??????????
	this : RegisterEvent("UNIT_MONEY");
	this : RegisterEvent("MONEYJZ_CHANGE")	
	this : RegisterEvent("QUICKUP_PET_SENDMSG")
end



function PetLingXingUp_OnLoad()


end



function PetLingXingUp_OnEvent(event)

	if event == "UI_COMMAND" and tonumber( arg0 ) == m_UI_NUM then
		
		if this : IsVisible() then
			return
		end
		
		local check  = tonumber(Pet:GetYuanbaoBuyState(1));--add:lby 2015
		if(check>=1)then
			PetLingXingUp_Yuanbao_Bind:SetCheck(0);
		else
			PetLingXingUp_Yuanbao_Bind:SetCheck(1);
		end	
		

		PetLingXingUp_CleanUp()
		PetLingXingUp_BeginCareObj( Get_XParam_INT(0) );
		this:Show()
		Pet : ShowPetList( 1 )
		PetLingXingUp_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetLingXingUp_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));

		PetLingXingUp_Quick_Up : Disable()
		PetLingXingUp_Quick_Up : SetText( "#{ZSKJT_130507_1}" )
		PetLingXingUp_Quick_Up_Animate:Play(false)

	elseif (event == "UNIT_MONEY" and this : IsVisible()) then
		PetLingXingUp_SelfMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));
		PetLingXingUp_UICheck()
	elseif (event == "MONEYJZ_CHANGE" and this : IsVisible() ) then
		PetLingXingUp_SelfJiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
		PetLingXingUp_UICheck()
	elseif event == "REPLY_MISSION_PET" and this : IsVisible() then
		
		PetLingXingUp_OnSelectPet( tonumber( arg0 ) )
		

	elseif event == "UPDATE_PET_PAGE"  and this:IsVisible() then
		PetLingXingUp_CleanUp()
	elseif event == "DELETE_PET"  and this:IsVisible() then
		this:Hide()
	end

	if (event == "QUICKUP_PET_SENDMSG") and (tonumber(arg0) == 2) then
		PetLingXingUp_Quick_ExeLXUp()
	end

end


--Close
function PetLingXingUp_Close_Window()
	this:Hide();
end

--OK
function PetLingXingUp_OK_Clicked()
	if m_PetIndex == -1  then
		return
	end
	
	local isExist = IsItemExist(20310116)
	if isExist == 0 then
		isExist = IsItemExist(20310160)
		if isExist == 0 then
			-- PushDebugMessage("#{RXZS_090804_15}")  --các hÕ trên ngß¶i khuyªt thiªu linh tính tång lên tài li®u: Linh Thú Tinh Phách.
			PetYuanbaoBuyLingxingAsk()
			return
		end
	end
	local hid,lid = Pet:GetGUID(m_PetIndex);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "Pet_LXUP" )
		Set_XSCRIPT_ScriptID( 800124 )
		Set_XSCRIPT_Parameter( 0, hid )
		Set_XSCRIPT_Parameter( 1, lid )
		Set_XSCRIPT_ParamCount( 2 )
	Send_XSCRIPT()
end

--Select Pet
function PetLingXingUp_SelectPet_Clicked()
	Pet : ShowPetList( 0 )
	Pet : ShowPetList( 1 )
end




function PetLingXingUp_Pet_Modle_TurnLeft( start )
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
	if(start == 1) then
		PetLingXingUp_FakeObject:RotateBegin(-0.3);
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
	else
		PetLingXingUp_FakeObject:RotateEnd();
	end

end


function PetLingXingUp_Pet_Modle_TurnRight( start )
	--hß¾ng hæu xoay tròn b¡t ð¥u
	if(start == 1) then
		PetLingXingUp_FakeObject:RotateBegin(0.3);
	--hß¾ng hæu xoay tròn kªt thúc
	else
		PetLingXingUp_FakeObject:RotateEnd();
	end
end


function PetLingXingUp_OnHidden()

	Pet:ShowPetList(0);
	PetLingXingUp_CleanUp()
end


function PetLingXingUp_OnSelectPet(petIndex)
	
	if( -1 == petIndex ) then
		return;
	end
	
	--trân thú ðã b¸ cái khác m£t biên lña ch÷n
	if (Pet:GetPetLocation(petIndex) ~= -1) then
		return;
	end

	--chßa biªn äo
	local gen = Pet:GetType(petIndex)
	if gen ~= nil and gen < 100 then	--100???????
		PushDebugMessage("#{RXZS_090804_13}")    --??????????????????????????
		return
	end
	--ng×ng phát tri¬n 
	if gen ~= nil and gen >= 110 then
		PushDebugMessage("#{RXZS_090804_14}")    --??????????????????????????
		return
	end

	PetLingXingUp_FakeObject:SetFakeObject("");
	Pet:SetSkillStudyModel(petIndex);

	PetLingXingUp_FakeObject:SetFakeObject( "My_PetStudySkill" );
	

	--c¡t trân thú th¶i ði¬m, phóng thích thßþng mµt cái trân thú
	if(m_PetIndex ~= -1) then
		Pet:SetPetLocation(m_PetIndex,-1);
	end

	m_PetIndex = petIndex;	--???????
	Pet:SetPetLocation(m_PetIndex,10);
--	Pet:ClosePetSkillStudyMsgBox()

	PetLingXingUp_UICheck()

end


function PetLingXingUp_CleanUp()
	PetLingXingUp_Money:SetProperty("MoneyNumber", 0 );
	PetLingXingUp_Pet_Text:SetText("")
	PetLingXingUp_OK:Disable()
	PetLingXingUp_Quick_Up:Disable()
	PetLingXingUp_Quick_Up : SetText( "#{ZSKJT_130507_1}" )
	PetLingXingUp_Quick_Up_Animate:Play(false)

	PetLingXingUp_FakeObject:SetFakeObject("");

	PetLingXingUp_Probability_Percent:SetText("")
	PetLingXingUp_Wuxing_Percent:SetText("")

	if(m_PetIndex ~= -1) then
		Pet:SetPetLocation(m_PetIndex,-1);
	end
	m_PetIndex = -1
end


function PetLingXingUp_UICheck()
	
	PetLingXingUp_Money:SetProperty("MoneyNumber", 0 );
	PetLingXingUp_Pet_Text:SetText("")
	PetLingXingUp_OK:Disable()
	PetLingXingUp_Quick_Up:Enable()
	PetLingXingUp_Quick_Up : SetText( "#{ZSKJT_130428_1}" )
	PetLingXingUp_Quick_Up_Animate:Play(true)
	if  m_PetIndex ~= -1 then
		local szPetName,szOn = Pet:GetPetList_Appoint(m_PetIndex);
		if  szOn ~= "on_packa"  then 
			Pet:SetPetLocation(m_PetIndex,-1);
			m_PetIndex = -1;
			PetLingXingUp_FakeObject:SetFakeObject("");
			PetLingXingUp_Probability_Percent:SetText("")
			PetLingXingUp_Wuxing_Percent:SetText("")
			return
		end
		
		local strName , strName2 = Pet:GetName(m_PetIndex)
		PetLingXingUp_Pet_Text:SetText(strName)	
		
		local gen = Pet:GetType(m_PetIndex)
		if gen >= 100 and gen < 110 then				 --100???????
			PetLingXingUp_Money:SetProperty("MoneyNumber", m_money[gen - 99] );	
			local selfMoney = Player:GetData("MONEY") + Player:GetData("MONEY_JZ") 

			if selfMoney >=  m_money[gen - 99]  then
				PetLingXingUp_OK:Enable()
			end
			local upRate = Pet:GetRate_LxUp(m_PetIndex)
			PetLingXingUp_Probability_Percent:SetText(upRate.."%")
			local upPercent = Pet:GetPercent_LxUp(m_PetIndex)
			local perStr = string.format("%0.1f" , upPercent / 10.0)
			PetLingXingUp_Wuxing_Percent:SetText(perStr.."%")
		else
			PetLingXingUp_Probability_Percent:SetText("")
			PetLingXingUp_Wuxing_Percent:SetText("")
		end
	end
end


--Care Obj
function PetLingXingUp_BeginCareObj(obj_id)
	
	m_ObjCared = DataPool : GetNPCIDByServerID(obj_id);
	this:CareObject(m_ObjCared, 1);
end

--nguyên bäo xác nh§n checkbox ði¬m ðánh
function PetLingxing_YBPay_Clicked() --add:lby2015????????

	local check  = tonumber(Pet:GetYuanbaoBuyState(1));

	if(check>=1)then
		PetLingXingUp_Yuanbao_Bind:SetCheck(1);
		Pet:SetYuanbaoBuyState(1, 0);
	else
		PetLingXingUp_Yuanbao_Bind:SetCheck(0);
		Pet:SetYuanbaoBuyState(1, 1);
	end	
	
end

--mau l© tång lên linh tính cái nút ði¬m ðánh
function PetLingXingUp_Quick_OK_Clicked()
	if PetLingXingUp_Quick_Check() == 1 then 	
		local lingxing = Pet : GetLixing( m_PetIndex )	
		local petName = Pet : GetPetList_Appoint( m_PetIndex )
		local cost = m_YuanBaoCosts[lingxing]
		--b¡n ra xác nh§n khuông
		PushEvent("QUICKUP_PET_CONFIRM", 2, tonumber(lingxing), tonumber(cost),0, tostring(petName))
	end
end

function PetLingXingUp_Quick_ExeLXUp()
	if PetLingXingUp_Quick_Check() == 1 then 	
		local hid,lid = Pet:GetGUID(m_PetIndex);
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "Quick_Pet_LXUP" )
			Set_XSCRIPT_ScriptID( 800124 )
			Set_XSCRIPT_Parameter( 0, hid )
			Set_XSCRIPT_Parameter( 1, lid )
			Set_XSCRIPT_ParamCount( 2 )
		Send_XSCRIPT()
	end
end

function PetLingXingUp_Quick_Check()
	--gia tång C¤p 15 phán ðoán
	local mylevel = Player:GetData("LEVEL");
	if mylevel < 15 then
		PushDebugMessage("#{ZSKJT_130717_01}")
		return 0
	end
	-- phán ðoán, ngß¶i ch½i trß¾c m£t hay không nghi®m chÑng nh¸ c¤p m§t mã

	-- ngß¶i ch½i trß¾c m£t hay không ðã lña ch÷n mµt con trân thú
	if m_PetIndex == -1  then
		PushDebugMessage("#{ZSKJT_130428_9}")
		return 0
	end

	--trß¾c m£t s· lña ch÷n trân thú hay không b¸ vây b¸ khóa trÕng thái
	if (Pet:IsProtect(m_PetIndex) == 1) then
		PushDebugMessage("#{ZSKSSJ_081113_06}")
		return 0
	end

	--trß¾c m£t s· lña ch÷n trân thú hay không b¸ vây xu¤t chiªn trÕng thái
	local petname,status = Pet:GetPetList_Appoint(m_PetIndex)
	if (status == "on_fight") then
		PushDebugMessage("#{ZSKJT_130428_23}")
		return 0
	end

	-- trß¾c m£t s· lña ch÷n trân thú linh tính hay không nhö 10
	local lingxing = Pet : GetLixing( m_PetIndex )
	if lingxing >= 10 then 
		ShowSystemTipInfo("#{RXZS_090804_14}")
		return 0
	end

	return 1
end

--add:lby2015
function PetYuanbaoBuyLingxingAsk()
	 
	local _material = 20310116

	local check  = tonumber(Pet:GetYuanbaoBuyState(1))
	
	if check == 1 then
			--không ð« c§p t¾i th¸  tñ ðµng mua
		
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name("PetLingxing_Yuanbao_Pay")
				Set_XSCRIPT_ScriptID(800124)
				Set_XSCRIPT_Parameter(0,_material)
				Set_XSCRIPT_Parameter(1,0)
				Set_XSCRIPT_ParamCount(2)
			Send_XSCRIPT()
			return 
		elseif check == 0 then
				
			Clear_XSCRIPT()
				Set_XSCRIPT_Function_Name("PetLingxing_Yuanbao_Pay")
				Set_XSCRIPT_ScriptID(800124)
				Set_XSCRIPT_Parameter(0,_material)
				Set_XSCRIPT_Parameter(1,1)
				Set_XSCRIPT_ParamCount(2)
			Send_XSCRIPT()
			return
		else return end

end
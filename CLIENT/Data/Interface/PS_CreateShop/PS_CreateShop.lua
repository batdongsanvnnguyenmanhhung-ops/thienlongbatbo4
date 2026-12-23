
local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;


--===============================================
-- OnLoad
--===============================================
function PS_CreateShop_PreLoad()
	this:RegisterEvent("PS_OPEN_CREATESHOP");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("PS_CLOSE_CREATESHOP");
	
end

function PS_CreateShop_OnLoad()
end

--===============================================
-- OnEvent
--===============================================
function PS_CreateShop_OnEvent(event)
	if ( event == "PS_OPEN_CREATESHOP" ) then
		this:Show();
		-- objCared = tonumber(arg0);
		objCared = PlayerShop:GetNpcId();
		this:CareObject(objCared, 1, "PS_CreateShop");

		PS_CreateShop_InputShopName:SetProperty("DefaultEditBox", "True");
		
		--buôn bán luÛ th×a
		local szCommercialFactor = PlayerShop:GetCommercialFactor();
		PS_CreateShop_TradeIndex:SetText("#{RCYH_180606_118}" .. szCommercialFactor);

		--trß¾c m£t có th¬ lái ðßþc ðiªm
		local nType = PlayerShop:GetCanOpenShopType();
		
		if(nType == 1)     then
			--chï có th¬ khai v§t ph¦m ðiªm
			PS_CreateShop_Text3:Show();
			PS_CreateShop_Text4:Hide();
			PS_CreateShop_Prop:Show();
			PS_CreateShop_Pet:Hide();
			PS_CreateShop_Prop:SetCheck(1);
			
		elseif(nType == 2) then
			--chï có th¬ khai süng v§t ðiªm
			PS_CreateShop_Text3:Hide();
			PS_CreateShop_Text4:Show();
			PS_CreateShop_Prop:Hide();
			PS_CreateShop_Pet:Show();
			PS_CreateShop_Pet:SetCheck(1);
			
		elseif(nType == 3) then
			--lßÞng chüng ðiªm ð«u có th¬ khai
			PS_CreateShop_Text3:Show();
			PS_CreateShop_Text4:Show();
			PS_CreateShop_Prop:Show();
			PS_CreateShop_Pet:Show();
			PS_CreateShop_Prop:SetCheck(1);
			PS_CreateShop_Pet:SetCheck(0);
		end

		local CreateType = PlayerShop:GetCreateType();
		if ( CreateType == 0 ) then
			PS_CreateShop_Demand_Text : SetText("#{RCYH_180606_99}".. szCommercialFactor .."#{RCYH_180606_100}");
			PS_CreateShop_DragTitle : SetText( "#{INTERFACE_XML_45}" );
		elseif (CreateType == 2) then --??????
			PS_CreateShop_Demand_Text : SetText("#{HFBC_90611_11}".. szCommercialFactor .."#{HFBC_90611_19}");
			PS_CreateShop_DragTitle : SetText( "#{HFBC_90611_10}" );
		else
			PS_CreateShop_Demand_Text:SetText("#{HFBC_90611_11}".. szCommercialFactor .."#{HFBC_90611_19}");
			PS_CreateShop_DragTitle : SetText( "#{HFBC_90611_10}" );
		end
		
		local nOpenNeedMoney = PlayerShop:GetMoney("open","self");
		PS_CreateShop_DemandMoney:SetProperty("MoneyNumber", tostring(nOpenNeedMoney));
	
		PS_CreateShop_CurrentlyMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")));

		PS_CreateShop_InputShopName:SetText("");

	elseif( event == "OBJECT_CARED_EVENT" )  then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			g_InitiativeClose = 1;
			this:Hide();

			--hüy bö quan tâm
			this:CareObject(objCared, 0, "PS_CreateShop");
		end
		
	elseif ( event == "PS_CLOSE_CREATESHOP" )   then
		this:Hide();
		--hüy bö quan tâm
		this:CareObject(objCared, 0, "PS_CreateShop");
		
	end

end

--===============================================
-- Refuse
--===============================================
function PS_CreateShopRefuse_Clicked()
	this:Hide();
	--hüy bö quan tâm
	this:CareObject(objCared, 0, "PS_CreateShop");

end

--===============================================
-- Accept
--===============================================
function PS_CreateShopAccept_Clicked()

	local szName = PS_CreateShop_InputShopName:GetText();
	local bItem = PS_CreateShop_Prop:GetCheck();
	local bPet  = PS_CreateShop_Pet:GetCheck();

	local temp;
	if  ( bItem == 1 )  then
		temp = 1;
	else
		temp = 2;
	end

	if  (bItem == bPet)  then
		temp = 0 ;
	end

	PlayerShop:CreateShop(szName,temp);
	
end

--===============================================
-- OnHiden
--===============================================
function PS_CreateShop_OnHiden()
		PS_CreateShop_InputShopName:SetProperty("DefaultEditBox", "False");
	
end
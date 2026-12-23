--UI COMMAND ID 198122

local g_clientNpcId = -1;

local g_ExchangeMaxBangGong = 200; --¿ÉÒÔ¶Ò»»µÄ°ï¹±ÉÏÏŞ
local g_ExchangeMinBangGong = 10;	--¿ÉÒÔ¶Ò»»µÄ°ï¹±ÏÂÏŞ

local g_GoldTicket_TabelIndex = 40004517;
local g_PaoShangLimitMoney = 0;		--ÏŞÖÆÈ¡³öµÄ½ğ±ÒÊıÁ¿

function Huoyuezhiduixian_PreLoad()

	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	--this:RegisterEvent("UNIT_GUILDPOINT"); --°ï¹±½çÃæÃ»ÓĞÊµÊ±Ë¢ĞÂ»úÖÆ£¬ÈËÎïÊôĞÔºÍ»áÔ±¹ÜÀí½çÃæ¶¼Ã»ÓĞ

end

function Huoyuezhiduixian_OnLoad()
end

function Huoyuezhiduixian_OnEvent(event)
	if(event == "UI_COMMAND" and tonumber(arg0) == 198122) then
		if this : IsVisible() then									-- Èç¹û½çÃæ¿ª×Å£¬Ôò²»´¦Àí
			return
		end
		Huoyuezhiduixian_Clear()
		HuoyuezhiDuixian_Moral_Value:SetText("1")
		HuoyuezhiDuixian_Moral_Value:SetProperty("DefaultEditBox", "True");
		HuoyuezhiDuixian_Moral_Value:SetSelected( 0, -1 )
		
		HuoyuezhiDuixian_Text3:SetText("S¯ ği¬m nång ğµng:"..tostring(Player:GetData( "ACCACTIVEPOINT" )))
		local nPonit = PlayerPackage:GetGoldTickValueByIndex(g_GoldTicket_TabelIndex);
		HuoyuezhiDuixian_Text1:SetText("S¯ ti«n thß½ng hµi:#{_MONEY"..nPonit.."}")
			
			
		--¼ÇÂ¼ÅÜÉÌÊ±¼ä ¼° ÏÔÊ¾ËµÃ÷ÎÄ×Ö
		g_PaoShangLimitMoney = Get_XParam_INT(1);
		if g_PaoShangLimitMoney > nPonit then
			g_PaoShangLimitMoney = nPonit
		end
		if g_PaoShangLimitMoney > 0 then
			local strText = ScriptGlobal_Format( "#{PSQJSJ_130529_01}", g_PaoShangLimitMoney )
			HuoyuezhiDuixian_Text4:SetText( strText );
		else
			HuoyuezhiDuixian_Text4:SetText("#{XHYZ_XML_5}");
		end

		this : Show()

		local npcObjId = Get_XParam_INT(0)
		g_clientNpcId = DataPool : GetNPCIDByServerID(npcObjId)
		if g_clientNpcId == -1 then
			PushDebugMessage("Chßa phát hi®n NPC")
			Huoyuezhiduixian_Close()
			return
		end

		this : CareObject( g_clientNpcId, 1, "Huoyuezhiduixian" )
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= g_clientNpcId) then
			return;
		end

		--Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ı£¬×Ô¶¯¹Ø±Õ
		if arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1=="destroy" then
			Huoyuezhiduixian_Close()
		end

--	elseif (event == "UNIT_GUILDPOINT" and this:IsVisible()) then
--
--		Huoyuezhiduixian_Moral_Value:SetProperty("DefaultEditBox", "True");
--		Huoyuezhiduixian_Moral_Value:SetSelected( 0, -1 )
--		Huoyuezhiduixian_Text1:SetText("#{BGCH_8901_23}"..tostring(Player:GetData("GUILDPOINT")))

	end

end

function HuoyuezhiDuixian_Cancel_Clicked()
	Huoyuezhiduixian_Close()
end

function Huoyuezhiduixian_Clear()
end

function Huoyuezhiduixian_Close()
	this:Hide()
	this:CareObject(g_clientNpcId, 0, "Huoyuezhiduixian")
	g_clientNpcId = -1
	Huoyuezhiduixian_Clear()
end

function HuoyuezhiDuixian_Count_Change()
	local str = HuoyuezhiDuixian_Moral_Value:GetText()
	local strNumber = 0;

	if ( str == nil ) then
		return;
	elseif( str == "" ) then
		strNumber = 1;
	else
		strNumber = tonumber( str );
	end

	str = tostring( strNumber );
	HuoyuezhiDuixian_Moral_Value:SetTextOriginal( str );

end

function HuoyuezhiDuixian_OK_Clicked()
	local str = HuoyuezhiDuixian_Moral_Value:GetText()
	local nNumber = 0

	if str == nil or str == "" then
		return
	end
	
	--°²È«Ê±¼ä
	if tonumber(DataPool:GetLeftProtectTime()) > 0 then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

	nNumber = tonumber(str)
	if nNumber <= 0 then
		PushDebugMessage("#{XHYZ_100125_12}")
		return
	end

	if nNumber > Player:GetData( "ACCACTIVEPOINT" ) then
		PushDebugMessage("#{XHYZ_100125_7}") --ÄúÄ¿Ç°ËùÓµÓĞµÄ»îÔ¾ÖµÊıÁ¿²»×ã£¬ÎŞ·¨½øĞĞ¶ÒÏÖÇë´ÓĞÂÊäÈë
		return
	end

	if PlayerPackage:GetGoldTickValueByIndex(g_GoldTicket_TabelIndex) == 0 then
		PushDebugMessage("#{XHYZ_100125_6}") --ÄúÃ»ÓĞÉÌ»á½ğÆ±»ò½ğÆ±ÄÚÎŞ½ğ±Ò£¬ÎŞ·¨½øĞĞ¶ÒÏÖ²Ù×÷
		return
	end

	Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "Huoyuezhiduixian" )
			Set_XSCRIPT_ScriptID( 889203 )
			Set_XSCRIPT_Parameter( 0, nNumber )
			Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()

	Huoyuezhiduixian_Close()
end

--=============================================
--
--=============================================
function HuoyuezhiDuixian_Max_Clicked()
	local nActPoint = Player:GetData( "ACCACTIVEPOINT" );
	--Max( µ±Ç°»îÔ¾ -10, 1 )
	local nMaxActPoint = nActPoint - 10;
	if nMaxActPoint < 1 then
		nMaxActPoint = 1;
	end

	--½ğÆ±×ÜÇ®Êı	
	local nAllMoney = PlayerPackage:GetGoldTickValueByIndex(g_GoldTicket_TabelIndex) - g_PaoShangLimitMoney;
			
	--Min [  Max ( µ±Ç°×Ü»îÔ¾Öµ £­ 10£¬1 ) £¬1 + int ( ½ğÆ±×ÜÇ®ÊıM ¡Á 0.5 ) ]
	nAllMoney = 1 + math.floor(nAllMoney / 20000);
	if nMaxActPoint > nAllMoney then
		nMaxActPoint = nAllMoney;
	end
    
  HuoyuezhiDuixian_Moral_Value:SetText( nMaxActPoint );
  HuoyuezhiDuixian_Moral_Value:SetProperty("DefaultEditBox", "True");
  HuoyuezhiDuixian_Moral_Value:SetSelected( 0, -1 );
end

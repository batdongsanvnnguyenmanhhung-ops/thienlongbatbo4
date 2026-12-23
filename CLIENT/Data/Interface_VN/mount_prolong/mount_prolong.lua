local g_Mount_Prolong_Frame_UnifiedPosition;

local Zuoqi_Button;
local Zuoqi_Bagpos = -1;
local Zuoqi_ItemIndex = -1;

local Zuoqi_Comfirm_Button;

local objCared = -1;

local ZQ_NPC_NAME = "Y Thiên Thái";
local ZQ_NPC_ID;

local g_Mount_Prolong_Level = 10;

local ProlongMaxDays = 360 --ÐøÆÚÌìÊýÉÏÏÞ£¨ÔÝ¶¨£©

local ProlongDays = 30 --Ã¿´ÎÐøÆÚÌìÊý£¨ÔÝ¶¨£©

local DaysUI;
local PaysUI;

--Ô¤¼ÓÔØº¯Êý£¬¿ÉÒÔ¶øÇÒÖ»ÄÜÔÚÕâÀï×¢²á½Å±¾¹ØÐÄµÄÊÂ¼þ
function Mount_Prolong_PreLoad()
	
	this:RegisterEvent("UI_COMMAND",true);
	
	
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false);
	this:RegisterEvent("UPDATE_MOUNT_PROLONG",true);--Å²Èë
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false);--Å²³ö
	this:RegisterEvent("UPDATE_YUANBAO",false); --Ôª±¦¸üÐÂ
	this:RegisterEvent("REFRESH_MOUNT",false)--×øÆï¸üÐÂ£¿£¡
	

		
	this:RegisterEvent("OBJECT_CARED_EVENT",false);  --npc¹ØÐÄ
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--½ø³¡¾°¹Ø±Õ½çÃæ

end

--¼ÓÔØ´°¿ÚµÄÊ±ºòµ÷ÓÃµÄº¯Êý£¬¼ÓÔØ´°¿ÚÊ±µ÷ÓÃÒ»´Î
function Mount_Prolong_OnEvent(event)
	
	if ( event == "ADJEST_UI_POS" ) then
		Mount_Prolong_ResetPos()
	elseif ( event == "UI_COMMAND" ) then
		if tonumber(arg0) == 810209011 then

			ZQ_NPC_ID = Get_XParam_INT(0);

				this:Show();
				
				if ZQ_NPC_ID == -1 then
					--donothing
				else
					objCared = DataPool : GetNPCIDByServerID(ZQ_NPC_ID);
					if objCared == -1 then
						PushDebugMessage("Dæ li®u máy chü có v¤n ð«");
						return;
					end
					BeginCareObject_Mount_Prolong()
				end
		end
	elseif( event == "UPDATE_MOUNT_PROLONG") then

		if arg0 == nil then
			return
		end

		Mount_Prolong_Update(tonumber(arg0));
	
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return
		end

		--Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			--È¡Ïû¹ØÐÄ
			Mount_Prolong_Close();
		end
	elseif( event == "VIEW_RESOLUTION_CHANGED" ) then
		Mount_Prolong_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		Mount_Prolong_OnHiden()		
	elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		Mount_Prolong_Yuanbao_Text:SetText(tostring(Player:GetData("YUANBAO")))
	elseif (event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible() ) then
		Mount_Prolong_Clear();
	end
end

function Mount_Prolong_OnLoad()

	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_Mount_Prolong_Frame_UnifiedPosition=Mount_Prolong_Frame:GetProperty("UnifiedPosition");
	Zuoqi_Button = Mount_Prolong_Frame2_Item;
	--local str = ScriptGlobal_Format("%s", tostring(Player:GetData("YUANBAO")));
	Mount_Prolong_Yuanbao_Text:SetText(tostring(Player:GetData("YUANBAO")))
	Zuoqi_Comfirm_Button = Mount_Prolong_Frame2_Button;
	--Zuoqi_Comfirm_Button:Disable()
	
	DaysUI = Mount_Prolong_Text_Days;
	PaysUI = Mount_Prolong_Yuanbao_Number;
	
	DaysUI:SetProperty("Visible", "False");
	PaysUI:SetProperty("Visible", "False");

end


function Mount_Prolong_OnShow()

	Mount_Prolong_ResetPos();


end

function Mount_Prolong_OnHiden()
	Mount_Prolong_Clear();
	StopCareObject_Mount_Prolong()
	ZQ_NPC_ID = -1
	this:Hide();
end

function Mount_Prolong_ResetPos()
  Mount_Prolong_Frame:SetProperty("UnifiedPosition", g_Mount_Prolong_Frame_UnifiedPosition);
end

--=========================================================
--¿ªÊ¼¹ØÐÄNPC£¬
--ÔÚ¿ªÊ¼¹ØÐÄÖ®Ç°ÐèÒªÏÈÈ·¶¨Õâ¸ö½çÃæÊÇ²»ÊÇÒÑ¾­ÓÐ¡°¹ØÐÄ¡±µÄNPC£¬
--Èç¹ûÓÐµÄ»°£¬ÏÈÈ¡ÏûÒÑ¾­ÓÐµÄ¡°¹ØÐÄ¡±
--=========================================================
function BeginCareObject_Mount_Prolong()

	this:CareObject(objCared, 1, "Mount_Prolong");

end

--=========================================================
--Í£Ö¹¶ÔÄ³NPCµÄ¹ØÐÄ
--=========================================================
function StopCareObject_Mount_Prolong()

	this:CareObject(objCared, 0, "Mount_Prolong");
	objCared = -1;

end

function Mount_Prolong_Clear()

		if Zuoqi_Bagpos ~= -1 then
			Zuoqi_Button : SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(Zuoqi_Bagpos,0);
			Zuoqi_Bagpos = -1;
			DaysUI:SetProperty("Visible", "False");
			PaysUI:SetProperty("Visible", "False");
		end
	--	Zuoqi_Comfirm_Button:Disable()
end


function Mount_Prolong_Update(param0)
	
	local pos_packet =tonumber(param0)
	
	local theAction = EnumAction(pos_packet, "packageitem");
	local ItemID = PlayerPackage : GetItemTableIndex(pos_packet)

	if theAction:GetID() ~= 0 then

		if(Player:GetLevel() < g_Mount_Prolong_Level) then
			PushDebugMessage("#{XQZJ_180831_09}")  --ÄúµÄµÈ¼¶²»×ã10¼¶£¬ÎÞ·¨½øÐÐ´Ë²Ù×÷¡£
			return
		end

		local isXushizuoqi = PlayerPackage:IsBagItemXSZQ(pos_packet); 
		--ÅÐ¶ÏÊÇ²»ÊÇÐøÊ±×øÆï
		if isXushizuoqi == 1 then
			--donothing
		elseif isXushizuoqi == 0 then
			PushDebugMessage("#{XQZJ_180831_11}");  --ÇëÄú·ÅÈë¿ÉÐøÊ±×øÆï¡£	
			return			
		end

	--ÊÇ·ñ¼ÓËø
	--	if PlayerPackage:IsLock(pos_packet) == 1 then
	--		PushDebugMessage("#{XQZJ_180831_10}");  --µ±Ç°ÎïÆ·ÒÑ¼ÓËø¡£
	--		return
	--	end

		local RemainingTime = XushizuoqiGetUsefulLife(pos_packet)
	
		if(RemainingTime == -1)then  
		--»¹Ã»¿ªÊ¼°ó¶¨¼ÆÊ±
		PushDebugMessage("#{XQZJ_180831_26}"); --ÒÑ°ó¶¨µÄÐøÆÚ×øÆï²Å¿É½øÐÐÐøÆÚ
			return
		end
		
		Zuoqi_Button:SetActionItem(theAction:GetID());
		PushDebugMessage("#{XQZJ_180831_12}");  --·ÅÈë×øÆï³É¹¦¡£	
		if Zuoqi_Bagpos ~= -1 then
			LifeAbility : Lock_Packet_Item(Zuoqi_Bagpos,0);
		end
			--ÈÃÖ®Ç°µÄ¶«Î÷±äÁÁ
			
		Zuoqi_Bagpos = pos_packet;
		LifeAbility : Lock_Packet_Item(Zuoqi_Bagpos,1);
		Zuoqi_ItemIndex = ItemID;
		
		
		DaysUI:SetProperty("Visible", "True");
		PaysUI:SetProperty("Visible", "True");
		--Zuoqi_Comfirm_Button:Enable()

		else

			Zuoqi_Button:SetActionItem(-1);
			LifeAbility : Lock_Packet_Item(Zuoqi_Bagpos,0);
			Zuoqi_Bagpos = -1;
			DaysUI:SetProperty("Visible", "False");
			PaysUI:SetProperty("Visible", "False");
		--	Zuoqi_Comfirm_Button:Disable()
			return
		end
end


function Mount_Prolong_Item_RClick()
	
	Mount_Prolong_Clear();
end

function Mount_Prolong_Clicked()
	
	if Zuoqi_Bagpos == -1 then
		PushDebugMessage("#{XQZJ_180831_13}");  --ÇëÄú·ÅÈë¿ÉÐøÊ±×øÆï¡£	
		return
	end
	
--	if PlayerPackage:IsLock(Zuoqi_Bagpos) == 1 then
--		PushDebugMessage("#{XQZJ_180831_10}");  --µ±Ç°ÎïÆ·ÒÑ¼ÓËø¡£
--		return
--	end
	
	local RemainingTime = XushizuoqiGetUsefulLife(Zuoqi_Bagpos)
	--PushDebugMessage("RemainingTime"..RemainingTime); 
	
	if(RemainingTime == -1)then  
		--»¹Ã»¿ªÊ¼°ó¶¨¼ÆÊ±
		PushDebugMessage("#{XQZJ_180831_26}"); --ÒÑ°ó¶¨µÄÐøÆÚ×øÆï²Å¿É½øÐÐÐøÆÚ
	elseif(RemainingTime == -2)	 then
		--¹ýÆÚ--´Óµ±Ç°ÈÕÆÚÐøÆÚ
		PushEvent( "MOUNT_PROLONG_CONFIRM", Zuoqi_Bagpos, ProlongDays );	
	elseif(RemainingTime < ProlongMaxDays - ProlongDays and RemainingTime >= 0) then
		PushEvent( "MOUNT_PROLONG_CONFIRM", Zuoqi_Bagpos, ProlongDays );	--Õý³£ÐøÆÚ
	elseif(RemainingTime >= ProlongMaxDays - ProlongDays) then
		PushDebugMessage("#{XQZJ_180831_15}")  --´óÓÚ¿ÉÐøÆÚÉÏÏÞ
	else
		PushDebugMessage("#{XQZJ_180831_13}"); --ÇëÄú·ÅÈë¿ÉÐøÊ±×øÆï¡£	
	end
	
--	PushDebugMessage("È¥Ö´ÐÐ·þÎñÆ÷½Å±¾£¡"); 
--	Clear_XSCRIPT();
--		Set_XSCRIPT_Function_Name( "DoProlong" );	-- º¯ÊýÃû
--		Set_XSCRIPT_ScriptID( 892941 );			-- ½Å±¾ºÅ
--		Set_XSCRIPT_Parameter( 0, Zuoqi_Bagpos );			-- ×øÆïbagpos
--		Set_XSCRIPT_ParamCount( 1 );			-- ²ÎÊý¸öÊý
--	Send_XSCRIPT();
end
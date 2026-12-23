--**************************
--lâm th¶i tay nãi
--**************************
--ô vuông cñc kÏ ðánh s¯
local GRID_BUTTONS_NUM = 120;
local GRID_BUTTONS = {};
local g_Packet_Temporary_Frame_UnifiedPosition
local g_bControlsInit = 0

function Packet_Temporary_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_TEMBANK", true)
	this:RegisterEvent("UPDATE_TEMBANK",false)
	this:RegisterEvent("UPDATE_TEMBANK_LOCK",false)
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",true)
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",true)
	-- b¡t ð¥u sØa sang lÕi cùng kªt thúc sØa sang lÕi
	this:RegisterEvent("BEGIN_PACKUP_TEMBANK",false)
	this:RegisterEvent("END_PACKUP_TEMBANK",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
end

function Packet_Temporary_OnLoad()
	g_Packet_Temporary_Frame_UnifiedPosition=Packet_Temporary_Frame:GetProperty("UnifiedPosition");
end

function Packet_Temporary_SetFramePos()
	local PacketUnionXPos = Variable:GetVariable("PacketUnionXPos");
	local PacketUnionYPos = Variable:GetVariable("PacketUnionYPos");
	if(PacketUnionXPos == nil or PacketUnionYPos ==nil) then
		return
	end

	local xi = string.find(PacketUnionXPos,"{")
	local xj = string.find(PacketUnionXPos,",")
	local xk = string.find(PacketUnionXPos,"}")
	local yi = string.find(PacketUnionYPos,"{")
	local yj = string.find(PacketUnionYPos,",")
	local yk = string.find(PacketUnionYPos,"}")
	if xi==nil or xj==nil or xk==nil or yi==nil or yj==nil or yk==nil then return	end;

	local xscale = string.sub(PacketUnionXPos,xi+1,xj-1)
	local xpos = string.sub(PacketUnionXPos,xj+1,xk-1)
	local yscale = string.sub(PacketUnionYPos,yi+1,yj-1)
	local ypos = string.sub(PacketUnionYPos,yj+1,yk-1)
	if xscale==nil or xpos==nil or yscale==nil or ypos==nil then return end;

--	local curResolution = Variable:GetVariable( "View_Resoution" );
	local xmax, ymax = GetCurClientSize()
	local PacketXPos=xscale*xmax + xpos	--????
	local PacketYPos=yscale*ymax + ypos	--???

	if 1 == SystemSetup:IsClassic() then
		--Packet ðµ rµng 208  ðµ cao 418 x v¸ trí -208 y v¸ trí -524
		--TemPacket ðµ rµng 370  ðµ cao 300 x v¸ trí  yv¸ trí -455
		local dist=370
		if PacketXPos>dist then--???????
			Packet_Temporary_Frame:SetProperty("UnifiedXPosition", "{0,"..(PacketXPos-440).."}");
			Packet_Temporary_Frame:SetProperty("UnifiedYPosition", "{0,"..(PacketYPos+69).."}");--69=524-455
		elseif xmax-(PacketXPos+208)>dist then--???????
			Packet_Temporary_Frame:SetProperty("UnifiedXPosition", "{0,"..(PacketXPos+208).."}");
			Packet_Temporary_Frame:SetProperty("UnifiedYPosition", "{0,"..(PacketYPos+69).."}");
		else
			--cam ch¸u v¸ trí
			Packet_Temporary_Frame_On_ResetPos()
		end
	else
		--Packet ðµ rµng 261  ðµ cao 464 x v¸ trí -261 y v¸ trí -580
		--TemPacket ðµ rµng 450  ðµ cao 353 x v¸ trí -711 y v¸ trí -530
		local dist=450
		if PacketXPos>dist then--???????
			Packet_Temporary_Frame:SetProperty("UnifiedXPosition", "{0,"..(PacketXPos-450).."}");
			Packet_Temporary_Frame:SetProperty("UnifiedYPosition", "{0,"..(PacketYPos+50).."}");--50=580-530
		elseif xmax-(PacketXPos+261)>dist then--???????
			Packet_Temporary_Frame:SetProperty("UnifiedXPosition", "{0,"..(PacketXPos+261).."}");
			Packet_Temporary_Frame:SetProperty("UnifiedYPosition", "{0,"..(PacketYPos+50).."}");
		else
			--cam ch¸u v¸ trí
			Packet_Temporary_Frame_On_ResetPos()
		end
	end
	
	
end
function Packet_Temporary_OnEvent(event)
	if event == "UI_COMMAND" and tonumber(arg0) == 201901051 then
		if(IsWindowShow("Packet_Temporary")) then
			Packet_Temporary_Update()
		else
			Packet_Temporary_SetFramePos()
			Packet_Temporary_InitSubControl()
			CloseWindow("Exchange", true)
			this:Show()
			Packet_Temporary_Update()
			-- Packet_Temporary_ActionsList:Flash()
		end
	elseif ( event == "UPDATE_TEMBANK") then
		Packet_Temporary_Update()
	elseif ( event == "UPDATE_TEMBANK_LOCK") then
		Packet_Temporary_Update()
	end
	if (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if tonumber(arg1) ~= nil and tonumber(arg1) ~= -1 then
		    Packet_Temporary_PutInItem(tonumber(arg1))
		end
	end
	if (event == "ADJEST_UI_POS" ) then
		Packet_Temporary_Frame_On_ResetPos()
	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Packet_Temporary_Frame_On_ResetPos()
	--Disable'sØa sang lÕi'
	elseif ( event == "BEGIN_PACKUP_TEMBANK" )   then
		Packet_Temporary_CleanButton:Disable()
	--Enable'sØa sang lÕi'
	elseif ( event == "END_PACKUP_TEMBANK" )	    then
		Packet_Temporary_CleanButton:Enable()
	elseif(event == "HIDE_ON_SCENE_TRANSED" ) then
		this:Hide()
	end
end

function Packet_Temporary_PutInItem(pos)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("PutInItem");
		Set_XSCRIPT_ScriptID(900019);
		Set_XSCRIPT_Parameter(0,pos)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
end
--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function Packet_Temporary_Frame_On_ResetPos()
  Packet_Temporary_Frame:SetProperty("UnifiedPosition", g_Packet_Temporary_Frame_UnifiedPosition);
end

function Packet_Temporary_InitSubControl()
	if g_bControlsInit==1 then
		return
	end
	g_bControlsInit=1
	for num=1, table.getn(GRID_BUTTONS) do
		GRID_BUTTONS[num]:SetActionItem(-1)
	end
	--Packet_Temporary_ActionsList:CleanAllElement("Packet_Temporary")
	GRID_BUTTONS = {}
	--m¾i b¡t ð¥u hoá 120 cái
	for i=1,GRID_BUTTONS_NUM do
		local bar = Packet_Temporary_ActionsList:AddChild("Packet_Temporary_SuperListItem")
		bar:SetProperty("SuperBarButtonHover","SuperBarHoverSection")
		bar:GetSubItem("Packet_Temporary_SuperListItemAction"):SetEvent("Clicked", string.format("Packet_Temporary_ItemClicked(%d)", i))
		bar:GetSubItem("Packet_Temporary_SuperListItemAction"):SetEvent("RBClicked", string.format("Packet_Temporary_ItemBtnClicked(%d)", i))
		bar:GetSubItem("Packet_Temporary_SuperListItemAction"):SetProperty("DraggingEnabled", "True")
		bar:GetSubItem("Packet_Temporary_SuperListItemAction"):SetProperty("DragAcceptName", "p"..tostring(i))
		table.insert(GRID_BUTTONS,bar);
	end
end

function Packet_Temporary_Update()

	for i=1, GRID_BUTTONS_NUM do
		local bar = GRID_BUTTONS[i]
		local ctrlAction = bar:GetSubItem("Packet_Temporary_SuperListItemAction")
		ctrlAction:SetActionItem(-1)
		ctrlAction:Enable();		
	end
	local Lock_Flag = 0
	for i=1, GRID_BUTTONS_NUM  do
		local bar = GRID_BUTTONS[i]
		local ctrlAction = bar:GetSubItem("Packet_Temporary_SuperListItemAction")
		local theAction, bLocked = Bank:EnumTemItem(i-1);
		if theAction:GetID() ~= 0 then
			ctrlAction:SetActionItem(theAction:GetID());
			if(bLocked == true) then
				ctrlAction:Disable();
				Lock_Flag = 1
			else
				ctrlAction:Enable();
			end
		else
			ctrlAction:SetActionItem(-1);
		end
	end
	if Lock_Flag == 0 then
		Packet_Temporary_CleanButton:Enable()
	else
		Packet_Temporary_CleanButton:Disable()
	end

	-- ð£c tä  quÖ th¸ nµi dung bi¬u hi®n ð£c thù tips
	Packet_Temporary_UpdateTipsText()
end

function Packet_Temporary_EventElementButton1Click()

end
function Packet_Temporary_EventElementMouseRClick()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local nIndex = tonumber(string.sub(arg0, ePos + 1, -1))
	if nIndex>=0 and GRID_BUTTONS[nIndex+1]~=nil then
		GRID_BUTTONS[nIndex+1]:DoAction()
	end
end

function Packet_Temporary_OnHiden()
	PushEvent("CLOSE_TEMBANK")
end
function Packet_Temporary_CloseFunction()
	this:Hide()
end
function Packet_Temporary_CleanButtonClk()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OpenPacketTemp");
		Set_XSCRIPT_ScriptID(900019);
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT();
	--Bank:TemBankPackUp()
end

function Packet_Temporary_CleanAllItem()
	local itemCount = Bank:GetTemBankItemNum()

	if itemCount == 0 then
		PushDebugMessage("#{SSCK_180821_21}")
	else
		PushEvent("DROP_ALL_ITEM_IN_TEMBANK")
	end
end

function Packet_Temporary_MoveAllItemToPacket()
	local itemCount = Bank:GetTemBankItemNum()

	if itemCount == 0 then
		PushDebugMessage("#{SSCK_180821_32}")
	else
		Bank:MoveAllTemBankItemToPacket()
	end
end
function Packet_Temporary_ItemClicked(id)


end

function Packet_Temporary_ItemBtnClicked(nIndex)
	if nIndex < 0 or nIndex > GRID_BUTTONS_NUM then
	    return
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("PacketTemporaryTakeout");
		Set_XSCRIPT_ScriptID(900019);
		Set_XSCRIPT_Parameter(0,nIndex - 1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
end
--================================================
-- ð£c tä  vì Tá Khai quÖ th¸ giao d¸ch ði bi¬u hi®n Tân TipText
--================================================
function Packet_Temporary_UpdateTipsText()
	Packet_Temporary_TipsText:SetText("#{SSCK_180821_03}")
end

function Packet_Temporary_HelpFunction()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "Packet_TemporaryHelp" )
		Set_XSCRIPT_ScriptID( 76 )
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end
--ZhenYuanGold.lua
--*********************
--chanh nguyên chú Kim m£t biên
--Author Tiêu Dao TØ
--QQ 857904341
--*********************
local g_UnifiedPosition;
local ZhenYuanGold_BagItems = {}

local ZhenYuanGold_AbsAttrMask = 50

--chân nguyên bao v¸ trí
local ZhenYuanGold_Bag	=	36
local ZhenYuanGold_Size	=	24

local ZhenYuanGold_ConvertingItem 	= -1

local ZhenYuanGold_CaredObjId = -1
local ZhenYuanGold_OK_Confirm = 0
local ZhenYuanGold_SelectedItemName = ""


--	Dñ thêm täi
function ZhenYuanGold_PreLoad()

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("PNEUMAITEM_CHANGED")
	this:RegisterEvent("PNEUMALIST_CHANGED")
	this:RegisterEvent("PNEUMA_DRAG_TO_SWITCHGOLD")
	this:RegisterEvent("TOGGLE_PNEUMA_UI")
	this:RegisterEvent("OPEN_WINDOW")
	this:RegisterEvent("PNEUMA_SWITCHGOLD_CONFIRM_OK")
	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	
end

--	Thêm täi
function ZhenYuanGold_OnLoad()
	g_UnifiedPosition = ZhenYuanGold_Frame:GetProperty("UnifiedPosition")
		
	for line=1,6 do
		for row=1,4 do
			ZhenYuanGold_BagItems[(line-1)*4+row] = _G[string.format("ZhenYuanGold_Space_Line%d_Row%d_button",line,row)]
		end
	end
end

--	Sñ ki®n xØ lý
function ZhenYuanGold_OnEvent(event)
	local objCared = 0--DataPool:GetCurDialogNpcId();
	if event == "PNEUMAITEM_CHANGED" or event=="PNEUMALIST_CHANGED" then
		if this:IsVisible() then
			ZhenYuanGold_UpdateBag()
			ZhenYuanGold_UpdateSelected()
		end
	elseif event == "UI_COMMAND" and tonumber(arg0) == 88995701 then
		if not this:IsVisible() then
			this:Show()
		end
		local nZJFCount = Get_XParam_INT(0)
		ZhenYuanGold_Notice:SetText( string.format("#cfff263các hÕ trß¾c m£t tay nãi trung có ðßþc #G%s#cfff263cái chßa b¸ khóa #Gchanh nguyên chú Kim phù #cfff263.", nZJFCount ) );
		--//////////////////////////////////////////
		local servid = Get_XParam_INT(1)
		if servid >= 0 then
			ZhenYuanGold_CaredObjId = 0--DataPool : GetNPCIDByServerID(servid)
			if ZhenYuanGold_CaredObjId ~= -1 then
				this:CareObject( ZhenYuanGold_CaredObjId, 1, "ZhenYuanGold" )
			end
			
			CloseWindow( "Packet",true )		
		end		
			
		ZhenYuanGold_ConvertingItem = -1
		ZhenYuanGold_UpdateSelected()
		ZhenYuanGold_UpdateBag()
		
	elseif (event == "PNEUMA_SWITCHGOLD_CONFIRM_OK") then
		ZhenYuanGold_OK_Confirm = 1
	elseif event == "ADJEST_UI_POS" then
		ZhenYuanGold_ResetPos();
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		ZhenYuanGold_ResetPos();
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
		this:CareObject(objCared, 0, "ZhenYuanGold");
		g_ObjCared = -1;
	elseif event == "OBJECT_CARED_EVENT" then
		if not this:IsVisible() then
			return
		end
		if tonumber(arg0) ~= ZhenYuanGold_CaredObjId then
			return
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if ( arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE ) or arg1=="destroy" then
			this:Hide()
		end
	elseif event == "PNEUMA_DRAG_TO_SWITCHGOLD" then	
		if tonumber(arg0) == -1 or ZhenYuanGold_TestDrag( tonumber(arg0) ) == 1 then
			ZhenYuanGold_ConvertingItem = tonumber(arg0)
		end
		ZhenYuanGold_UpdateSelected()
		ZhenYuanGold_UpdateBag()
	--cùng chân nguyên m£t biên bài xích nhau
	elseif (event=="TOGGLE_PNEUMA_UI") or (event=="UI_COMMAND" and tonumber(arg0) == 80800799) then
		this:Hide()
	elseif event == "OPEN_WINDOW" and arg0 == "ZhenYuan" then
		this:Hide()
	end

end

function ZhenYuanGold_ItemBtnClicked(x,y)
	local nIndexPos = 1+(x-1)*4+y-1
	if ZhenYuanGold_TestDrag( nIndexPos ) == 1 then
		ZhenYuanGold_ConvertingItem = nIndexPos
	end
	ZhenYuanGold_UpdateSelected()
	ZhenYuanGold_UpdateBag()
end

function ZhenYuanGold_TestDrag( nIndexPos )	
--	PushDebugMessage("nIndexPos "..nIndexPos)
	local theAction = DataPool:GetZhenYuanPacket(nIndexPos)
	local addtype 	= DataPool:GetPneumaProperty( DataPool:GetZhenYuanPacket(nIndexPos), 3 )
	local quality   = DataPool:GetPneumaProperty( DataPool:GetZhenYuanPacket(nIndexPos), 2 )
		
	if theAction ~= 0 and addtype ~= -1 then
		--phäi là màu cam chân nguyên
		if quality ~= nil and quality ~= 5 then
			PushDebugMessage( "#{CYZJ_150212_13}" )
			return 0
		end
	else
		return 0
	end
	return 1
end

function ZhenYuanGold_UpdateDrag( nIndexPos )

	if nIndexPos < 0 and nIndexPos > 24 then
		ZhenYuanGold_LeftFrame_Item:SetActionItem(-1)
		ZhenYuanGold_RightFrame_Item:SetActionItem(-1)	
	else
		--ðãi chuy¬n hoán
		local TempPneumaData = DataPool:GetZhenYuanID(DataPool:GetZhenYuanPacket(nIndexPos))
		if TempPneumaData ~= -1 then
			local theAction = DataPool:CreateActionItemForShow(TempPneumaData,1)
			if theAction and theAction:GetID() ~= 0 then
				ZhenYuanGold_LeftFrame_Item:SetActionItem(theAction:GetID())
			end
		end
		--chuy¬n hoán sau
		local GlobalData = DataPool:GetConvertPneuma(DataPool:GetZhenYuanPacket(nIndexPos)) --????
		if TempPneumaData ~= -1 then
			theAction = DataPool:CreateActionItemForShow(GlobalData,1)
			if theAction then
				ZhenYuanGold_RightFrame_Item:SetActionItem(theAction:GetID())
			end
		end
	end
		
	ZhenYuanGold_OK_Confirm = 0;	
end

function ZhenYuanGold_UpdateSelected()

	ZhenYuanGold_UpdateDrag( ZhenYuanGold_ConvertingItem )

	local isempty = 1
	if ZhenYuanGold_ConvertingItem ~= -1 then
		local label1,label12,label3,label4,label5,label6,label7,label8 = DataPool:GetPneumaSwitchGoldProperty( DataPool:GetZhenYuanPacket(ZhenYuanGold_ConvertingItem))
		if label1 then
			isempty = 0
			ZhenYuanGold_SelectedItemName = label1;
			ZhenYuanGold_LeftFrame_Name:SetText( label1 )
			ZhenYuanGold_LeftFrame_Level:SetText( string.format("#cfff263c¤p b§c: #G%s", tostring(label12) ) )
			ZhenYuanGold_LeftFrame_Desc:SetText( string.format("#cfff263miêu tä: #W%s", label3 ) )
			ZhenYuanGold_LeftFrame_Next:SetText( string.format("#cfff263hÕ c¤p: #W%s", label4 ) )
			
			ZhenYuanGold_RightFrame_Name:SetText( label5 )
			ZhenYuanGold_RightFrame_Level:SetText( string.format("#cfff263c¤p b§c: #G%s", tostring(label6) ) )
			ZhenYuanGold_RightFrame_Desc:SetText( string.format("#cfff263miêu tä: #W%s", label7 ) )
			ZhenYuanGold_RightFrame_Next:SetText( string.format("#cfff263hÕ c¤p: #W%s", label8 ) )

		end
	end

	if isempty == 1 then
		ZhenYuanGold_SelectedItemName = "";
		ZhenYuanGold_LeftFrame_Name:SetText( "" )
		ZhenYuanGold_LeftFrame_Level:SetText( string.format("#cfff263c¤p b§c: #G%s","  ") )
		ZhenYuanGold_LeftFrame_Desc:SetText( string.format("#cfff263miêu tä: #W%s","  ") )
		ZhenYuanGold_LeftFrame_Next:SetText( string.format("#cfff263hÕ c¤p: #W%s","  ") )
		
		ZhenYuanGold_RightFrame_Name:SetText( "" )
		ZhenYuanGold_RightFrame_Level:SetText( string.format("#cfff263c¤p b§c: #G%s","  ") )
		ZhenYuanGold_RightFrame_Desc:SetText( string.format("#cfff263miêu tä: #W%s","  ") )
		ZhenYuanGold_RightFrame_Next:SetText( string.format("#cfff263hÕ c¤p: #W%s","  ") )
		
	end

end

function ZhenYuanGold_UpdateBag()

	for i=1, ZhenYuanGold_Size do
				
		local TempPneumaData = DataPool:GetZhenYuanID(DataPool:GetZhenYuanPacket(i))
		if TempPneumaData ~= -1 then
			local theAction = DataPool:CreateActionItemForShow(TempPneumaData,1)
			if theAction:GetID() ~= 0 then
				ZhenYuanGold_BagItems[i]:SetActionItem(theAction:GetID());
				if ZhenYuanGold_ConvertingItem == i then
					ZhenYuanGold_BagItems[i]:Disable()
				else
					ZhenYuanGold_BagItems[i]:Enable()
				end
			else
				ZhenYuanGold_BagItems[i]:SetActionItem(-1);
			end
		else
			ZhenYuanGold_BagItems[i]:SetActionItem(-1);
		end
	end
end

--xác ð¸nh thuyên chuy¬n
function ZhenYuanGold_OnOk()
	
	-- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{CYZJ_150212_15}")
		return
	end
	
	local addtype 	= DataPool:GetPneumaProperty( DataPool:GetZhenYuanPacket(ZhenYuanGold_ConvertingItem), 3 )
	local quality   = DataPool:GetPneumaProperty( DataPool:GetZhenYuanPacket(ZhenYuanGold_ConvertingItem), 2 )
		
	if DataPool:GetZhenYuanPacket(ZhenYuanGold_ConvertingItem) == 0 or addtype == -1 then
		PushDebugMessage( "#{CYZJ_150212_16}" )
		return
	end
	
	--hay không màu cam chân nguyên
--	PushDebugMessage("ZhenYuanGold_ConvertingItem "..ZhenYuanGold_ConvertingItem)
	local quality   = DataPool:GetPneumaProperty( DataPool:GetZhenYuanPacket(ZhenYuanGold_ConvertingItem), 2 )
	if quality ~= nil and quality ~= 5 then
		PushDebugMessage( "#{CYZJ_150212_17}" )
		return
	end	
		
	if ZhenYuanGold_OK_Confirm == 0 then
		local strType = "Chân nguyên"
		if addtype > ZhenYuanGold_AbsAttrMask then
			strType = "H°n nguyên"
		end
		msg =  string.format("    #cfff263các hÕ xác nh§n s¨ #G%s#cfff263chú Vi #Gmàu vàng #cfff263ph¦m giai sao, chú Kim sau #G%s#cfff263c¤p b§c s¨ không phát sinh biªn hóa. Nªu các hÕ xác nh§n chú Kim, xin ði¬m ðánh #Gxác ð¸nh cái nút #cfff263sau, lÕi ði¬m ðánh #Gchú Kim cái nút #cfff263.",ZhenYuanGold_SelectedItemName, strType)
		GameProduceLogin:GameLoginShowSystemInfo(msg)
		ZhenYuanGold_OK_Confirm = 1;
		return
	else
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name("OnZhenYuanGoldConfirm")
			Set_XSCRIPT_ScriptID(990020)
			Set_XSCRIPT_Parameter(0,ZhenYuanGold_ConvertingItem)
			Set_XSCRIPT_ParamCount(1)
		Send_XSCRIPT()
		
		ZhenYuanGold_OK_Confirm = 0;
	end
	
end

function ZhenYuanGold_OnCancel()
	this:Hide()
end

function ZhenYuanGold_OnCancelSwitchGold()
	ZhenYuanGold_ConvertingItem = -1
	ZhenYuanGold_UpdateSelected()
	ZhenYuanGold_UpdateBag()
end

function ZhenYuanGold_ResetPos()
	ZhenYuanGold_Frame:SetProperty("UnifiedPosition", g_UnifiedPosition);
end
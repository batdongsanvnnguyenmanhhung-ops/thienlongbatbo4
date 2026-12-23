--ProtectGoodsDel.lua
--tiêu hüy quý tr÷ng v§t ph¦m ð¯i thoÕi khuông

local	g_btnItem				--???
local	g_posItem	= -1	--?????????

local	MAX_OBJ_DISTANCE	= 3.0
local	g_objCared 				= -1

function ProtectGoodsDel_PreLoad()
	this:RegisterEvent( "UI_COMMAND" )
	this:RegisterEvent( "UPDATE_PROTECTGOODSDEL" )
	this:RegisterEvent( "OBJECT_CARED_EVENT" )
	this:RegisterEvent( "PACKAGE_ITEM_CHANGED" )
end

function ProtectGoodsDel_OnLoad()
	g_btnItem	= ProtectGoodsDel_Item
end

function ProtectGoodsDel_OnEvent( event )
	--Tá Khai m£t biên
	if( event == "UI_COMMAND" and tonumber(arg0) == 43 ) then
		ProtectGoodsDel_OnOpen()
		
		local	xx		= Get_XParam_INT( 0 )
		g_objCared	= DataPool : GetNPCIDByServerID( xx )
		AxTrace( 0, 1, "xx="..xx .. " objCared="..g_objCared )
		if g_objCared == -1 then
				return
		end

		BeginCareObject_ProtectGoodsDel( g_objCared )
		return
	end

	--v§t ph¦m tha túm ðªn lan nµi
	if( event == "UPDATE_PROTECTGOODSDEL" ) then
		AxTrace( 0, 1, "arg0="..arg0 )
		if arg0 ~= nil then
			ProtectGoodsDel_Clear()
			ProtectGoodsDel_Update( tonumber(arg0) )
		end
		return
	end
	
	--quan tâm NPC
	if( event == "OBJECT_CARED_EVENT" and this:IsVisible() ) then
		if( tonumber(arg0) ~= g_objCared ) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if( arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE or arg1 == "destroy" ) then
			ProtectGoodsDel_OnClose()
		end
		return
	end
	
	--tay nãi lý v§t ph¦m phát sinh biªn hóa
	if( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() ) then
		if( arg0 ~= nil and -1 == tonumber(arg0) ) then
			return
		end

		if( arg0 ~= nil and g_posItem == tonumber(arg0) ) then
				ProtectGoodsDel_Clear()
				ProtectGoodsDel_Update( tonumber(arg0) )
		end
		return
	end
end

--Tá Khai m£t biên
function ProtectGoodsDel_OnOpen()
	if not this:IsVisible() then
		this:Show()
	end
	
	--nh§n ðßþc trß¾c m£t xin xóa bö quý tr÷ng v§t ph¦m trÕng thái, 0: Chßa xin; 1: Ðang · xin; 2: Nh§n ðßþc xóa bö tß cách
	local	state = Get_XParam_INT( 1 )
	DelProtectGoodsOps("SET_STATE", state)
	if state == 1 or state == 2 then
		ProtectGoodsDel_Button_Apply:Disable()
		ProtectGoodsDel_Button_CancelApply:Enable()
	else
		ProtectGoodsDel_Button_Apply:Enable()
		ProtectGoodsDel_Button_CancelApply:Disable()
	end
	ProtectGoodsDel_Clear()
end

--ðóng cØa m£t biên
function ProtectGoodsDel_OnClose()
	this:Hide()
	
	StopCareObject_ProtectGoodsDel( g_objCared )
	g_objCared	= -1
end

--tiêu hüy cái nút
function ProtectGoodsDel_OnDestroy()
	if g_posItem ~= -1 then
		--Tá Khai xác nh§n m£t biên
		DelProtectGoodsOps("OPEN_CONFIRM", g_objCared, g_posItem)
	end
end

--hüy bö cái nút
function ProtectGoodsDel_OnCancel()
	ProtectGoodsDel_OnClose()
end

--rØa sÕch v§t ph¦m
function ProtectGoodsDel_Clear()
	g_btnItem : SetActionItem( -1 );
	LifeAbility : Lock_Packet_Item( g_posItem, 0 )
	g_posItem	= -1
	ProtectGoodsDel_Button_Accept:Disable()
end

--näy sinh cái m¾i v§t ph¦m
function ProtectGoodsDel_Update( pos_taskitem )
	local	pos	= tonumber( pos_taskitem )
	local	theAction	= EnumAction( pos, "packageitem" )
	
	if theAction:GetID() ~= 0 then
		if PlayerPackage : IsLock( pos ) == 1 then
			PushDebugMessage( "#{SZPR_091023_16}" )
			return
		end
		
		local state = DelProtectGoodsOps("GET_STATE")
		if state ~=2 then
			if state == 0 then
				PushDebugMessage( "#{SCGZ_091119_09}" )
				return
			elseif state == 1 then
				PushDebugMessage( "#{SCGZ_091119_08}" )
				return
			else
				return
			end
		end
		
		if PlayerPackage : IsProtectGoods( pos ) ~= 1 then
			PushDebugMessage( "#{SCGZ_091119_10}" )
			return
		end

		g_btnItem : SetActionItem( theAction:GetID() )
		if g_posItem ~= -1 then
			LifeAbility : Lock_Packet_Item( g_posItem, 0 )
		end

		--· tay nãi trung khóa trú này v§t ph¦m
		g_posItem	= pos
		LifeAbility : Lock_Packet_Item( g_posItem, 1 )
		ProtectGoodsDel_Button_Accept:Enable()

	else
		ProtectGoodsDel_Clear()
		return
	end

end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_ProtectGoodsDel( objCaredId )
	this:CareObject( objCaredId, 1, "ProtectGoodsDel" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_ProtectGoodsDel( objCaredId )
	this:CareObject( objCaredId, 0, "ProtectGoodsDel" )
end

function ProtectGoodsDel_OnHide()
	ProtectGoodsDel_Clear();
end

function ProtectGoodsDel_OnApply()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ApplyDelProtectGoods");
		Set_XSCRIPT_ScriptID(124);
		Set_XSCRIPT_Parameter(0,tonumber(g_objCared));
		Set_XSCRIPT_Parameter(1,tonumber(1));
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
end

function ProtectGoodsDel_OnCancelApply()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("ApplyDelProtectGoods");
		Set_XSCRIPT_ScriptID(124);
		Set_XSCRIPT_Parameter(0,tonumber(g_objCared));
		Set_XSCRIPT_Parameter(1,tonumber(0));
		Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
end
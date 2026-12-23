--MissionObjDel.lua
--tiêu hüy nhi®m vø v§t ph¦m ð¯i thoÕi khuông

local	g_btnItem				--???
local	g_txtItem				--????
local	g_posItem	= -1	--?????????

local	MAX_OBJ_DISTANCE	= 3.0
local	g_objCared 				= -1

local	g_SpecialItemTable = 
{
	30900076,	--?????
}

function MissionObjDel_PreLoad()
	this:RegisterEvent( "UI_COMMAND" )
	this:RegisterEvent( "UPDATE_MISOBJDEL" )
	
	this:RegisterEvent( "OBJECT_CARED_EVENT" )
	this:RegisterEvent( "PACKAGE_ITEM_CHANGED" )
end

function MissionObjDel_OnLoad()
	g_btnItem	= MissionObjDel_Item
	g_txtItem	= MissionObjDel_Item_Explain
end

function MissionObjDel_OnEvent( event )
	--Tá Khai m£t biên
	if( event == "UI_COMMAND" and tonumber(arg0) == 42 ) then
		MissionObjDel_OnOpen()
		
		local	xx		= Get_XParam_INT( 0 )
		g_objCared	= DataPool : GetNPCIDByServerID( xx )
		AxTrace( 0, 1, "xx="..xx .. " objCared="..g_objCared )
		if g_objCared == -1 then
				PushDebugMessage( "Servertruy®n t¾i s¯ li®u có v¤n ð«." )
				return
		end

		BeginCareObject_MisObjDel( g_objCared )
		return
	end

	--v§t ph¦m tha túm ðªn lan nµi
	if( event == "UPDATE_MISOBJDEL" ) then
		AxTrace( 0, 1, "arg0="..arg0 )
		if arg0 ~= nil then
			MissionObjDel_Clear()
			MissionObjDel_Update( tonumber(arg0) )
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
			MissionObjDel_OnClose()
		end
		return
	end
	
	--tay nãi lý v§t ph¦m phát sinh biªn hóa
	if( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() ) then
		if( arg0 ~= nil and -1 == tonumber(arg0) ) then
			return
		end

		if( arg0 ~= nil and g_posItem == tonumber(arg0) ) then
				MissionObjDel_Clear()
				MissionObjDel_Update( tonumber(arg0) )
		end
		return
	end
end

--Tá Khai m£t biên
function MissionObjDel_OnOpen()
	this:Show()
end

--ðóng cØa m£t biên
function MissionObjDel_OnClose()
	this:Hide()
	
	StopCareObject_MisObjDel( g_objCared )
	g_objCared	= -1
end

--tiêu hüy cái nút
function MissionObjDel_OnDestroy()
	if g_posItem ~= -1 then
		Clear_XSCRIPT()
			Set_XSCRIPT_ScriptID( 124 )
			Set_XSCRIPT_Function_Name( "OnDestroy" )
			Set_XSCRIPT_Parameter( 0, g_posItem )
			Set_XSCRIPT_ParamCount( 1 )
		Send_XSCRIPT()
	else
		PushDebugMessage( "Xin ðem phäi tiêu hüy nhi®m vø v§t ph¦m tha ðµng ðªn v§t ph¦m khuông trung" )
	end
end

--hüy bö cái nút
function MissionObjDel_OnCancel()
	MissionObjDel_OnClose()
end

--rØa sÕch v§t ph¦m
function MissionObjDel_Clear()
	g_btnItem : SetActionItem( -1 );
	g_txtItem : SetText( "V§t ph¦m nhi®m vø mu¯n hüy" )
	LifeAbility : Lock_Packet_Item( g_posItem, 0 )
	g_posItem	= -1
end

--näy sinh cái m¾i v§t ph¦m
function MissionObjDel_Update( pos_taskitem )
	local	pos	= tonumber( pos_taskitem )
	local	theAction	= EnumAction( pos, "packageitem" )
	
	if theAction:GetID() ~= 0 then
		local bExclude = 0
		local nDefId = theAction:GetDefineID()
		--ð£c thù v§t ph¦m cûng có th¬ tiêu hüy
		for _, iid in g_SpecialItemTable do
			if iid == nDefId then
				bExclude = 1
			end
		end

		if bExclude ~= 1 and LifeAbility : GetItem_Class( pos ) ~= 4 then
			PushDebugMessage( "Chï có th¬ tiêu hüy nhi®m vø v§t ph¦m" )
			return
		end

		g_btnItem : SetActionItem( theAction:GetID() )
		g_txtItem : SetText( theAction:GetName() )
		if g_posItem ~= -1 then
			LifeAbility : Lock_Packet_Item( g_posItem, 0 )
		end

		--· tay nãi trung khóa trú này v§t ph¦m
		g_posItem	= pos
		LifeAbility : Lock_Packet_Item( g_posItem, 1 )

	else
		MissionObjDel_Clear()
		return
	end

end

--=========================================================
--b¡t ð¥u quan tâm NPC,
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function BeginCareObject_MisObjDel( objCaredId )
	this:CareObject( objCaredId, 1, "MissionObjDel" )
end

--=========================================================
--ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_MisObjDel( objCaredId )
	this:CareObject( objCaredId, 0, "MissionObjDel" )
end

function MissionObjDel_OnHide()
	MissionObjDel_Clear();
end
local g_BackGroupName = {[0] = "WorldMap", [1] = "WorldMap_KVK", [2] = "WorldMap_KVKKW"}--???????????????WorldMap_KVK?????jpg_WorldMap_KVKXX.dds???????????~~
local g_CurWorldMapType = 0 --0:?????1??????2-????

local g_Image = {
	[1] = "",
	[2] = "",
	[3] = "",
}

local g_ManorId = {432,434,202}
local g_ManorName = {"Hãn Huyªt Lînh","Côn Lôn Phúc Ð¸a","Thánh höa cung"}

local g_pic ={"set:BHSDUI1 image:BHSD_Gold","set:BHSDUI1 image:BHSD_Silver","set:BHSDUI1 image:BHSD_Copper"}

--có bao nhiêu cái trß¶ng cänh
function LargeMap_PreLoad()
	this:RegisterEvent("TOGLE_LARGEMAP");
	this:RegisterEvent("TEAM_CHANGE_WORLD");
	--m²i mµt cái trß¶ng cänh ðáp s¯ theo
   -- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED");
	this:RegisterEvent("ACC_CHANGE_TIPS")
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("REFRESH_LARGEMAP_KBUILDINGOCCUPIEDINFO")
end

function LargeMap_OnLoad()
	g_Image[1] = LargeMap_hanxueling
	g_Image[2] = LargeMap_kunlunfudi
	g_Image[3] = LargeMap_shenghuogong
	LargeMap_QiehuanKVK:Hide()
end

function LargeMap_OnEvent(event)
	if ( event == "TOGLE_LARGEMAP" ) then
		if( arg0 == "2" ) then
			if( this:IsVisible() ) then
				LargeMap_Close();
			else
				LargeMap_Show();
			end
		elseif ( arg0 == "1" ) then
			LargeMap_Show()
		else
			LargeMap_Close();
		end
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		LargeMap_Frame_On_ResetPos();	
	elseif ( event == "TEAM_CHANGE_WORLD" ) then
			if( LargeMap_Frondground:IsVisible() ) then
				LargeMap_Frondground:UpdateWorldMap();
			end
	elseif ( event == "ACC_CHANGE_TIPS" )	then
		LargeMap_ChangeButtonTip()
		return;
	elseif(event == "UI_COMMAND" ) then
		if arg0 == "20150414" then
			if g_CurWorldMapType == 0 then
				local guildnames={"#rThuµc bang hµi: ","#rThuµc bang hµi: ","#rThuµc bang hµi: "}
				local manorId={-1,-1,-1}
				
				for i=1,3 do
					guildnames[i] = guildnames[i]..Get_XParam_STR(i-1)
					manorId[i] = Get_XParam_INT(i-1)
					if manorId[i] == 434 then
						manorId[i] = 254
					elseif manorId[i] == 432 then
						manorId[i] = 255
					elseif manorId[i] == 202 then
						manorId[i] = 256
					end
				end
				
				LargeMap_Frondground:InitWorldMap(0,0,manorId[1],manorId[2],manorId[3],guildnames[1],guildnames[2],guildnames[3])
			end
						
		end
	elseif event == "REFRESH_LARGEMAP_KBUILDINGOCCUPIEDINFO" then
		if this:IsVisible() then
			local KBuildingOccupiedInfo = KBuildingGroup:GetKBuildingOccupiedInfo()
			LargeMap_Frondground:InitWorldMap(1,0,KBuildingOccupiedInfo)
		end
	end
end

function LargeMap_Close()
	this:Hide()
	local nCurrentSelectScene = LargeMap_Frondground:GetCurrentSelectScene(); --?????????

	if( nCurrentSelectScene == GetSceneID() ) then
		ToggleSceneMap( 1 );
	end
end

function LargeMap_Show()
	ToggleSceneMap( 0 );--??????
	LargeMap_AskManorInfo()
	LargeMap_OpenNormalWorld_Map()
	this:Show();
end

function LargeMap_Qiehuan_Clicked()
	ToggleSceneMap( 1 )
end

function LargeMap_QiehuanKVK_Clicked()
	if g_CurWorldMapType == 0 then
		LargeMap_OpenKVKWorld_Map()
	else
		LargeMap_AskManorInfo()
		LargeMap_OpenNormalWorld_Map()
	end	
	this:Show()
end

function LargeMap_Click_KVKScene() --??KVK???? ??
	LargeMap_OpenKVKWorld_Map()
end

function LargeMap_OpenKVKWorld_Map()
	if g_CurWorldMapType ~= 1 then
		--trß¾c m£t là bình thß¶ng thª gi¾i bän ð°
		LargeMap_Frondground:Hide()
		LargeMap_Frondground_KVK:InitWorldMap()
		LargeMap_Frondground_KVK:Show()
		g_CurWorldMapType = 1
		LargeMap_QiehuanKVK:SetText("#{DTQH_090305_2}")
		LargeMap_QiehuanKVK:SetToolTip("#{KVKGZ_110620_144}")
		LargeMap_QiehuanKVK:SetProperty("Visible","True")
	else
		LargeMap_Frondground_KVK:InitWorldMap()
	end
end

function LargeMap_OpenNormalWorld_Map()
	if g_CurWorldMapType ~= 0 then
		--trß¾c m£t là KVKthª gi¾i bän ð°
		LargeMap_Frondground_KVK:Hide()
		LargeMap_Frondground:InitWorldMap()
		LargeMap_Frondground:Show()
		g_CurWorldMapType = 0
		LargeMap_QiehuanKVK:SetText("#{KVKGZ_110620_133}")
		LargeMap_QiehuanKVK:SetToolTip("#{KVKGZ_110620_143}")
		LargeMap_QiehuanKVK:SetProperty("Visible","True")
	else
		LargeMap_Frondground:InitWorldMap()
	end
end

function LargeMap_Click_NormalScene()

	local g_CurSelectSceneID = LargeMap_Frondground:GetProperty("CurrentScene")
	if  tonumber(g_CurSelectSceneID) == 4294967295 then
		return
	end
	local mapname = GetSceneMapByID(g_CurSelectSceneID)
	--gæi ði tin tÑc
	PushEvent("TOGLE_SCENE_MAP", tostring(mapname), "3", g_CurSelectSceneID);
	this:Hide()
	--SceneMap_Show_OhterScene( mapname , g_CurSelectSceneID)

end

function LargeMap_Frame_On_ResetPos()
	local curResolution = Variable:GetVariable( "View_Resoution" );
	local split = string.sub(curResolution, 4, 4);
	local curResolutionL;
	if split == "," then
		curResolutionL = string.sub(curResolution, 1, 3);
	else
		curResolutionL = string.sub(curResolution, 1, 4);
	end
	local number = tonumber(curResolutionL)
	
	if number ~= nil and number <= 900 then
		LargeMap_Frondground_Text : SetProperty("UnifiedXPosition", "{0.500000,-395.000000}");
		LargeMap_Frondground_Text : SetProperty("UnifiedYPosition", "{1.000000,-25.000000}");
	else		
		LargeMap_Frondground_Text : SetProperty("UnifiedXPosition", "{0.500000,-203.000000}");
		LargeMap_Frondground_Text : SetProperty("UnifiedYPosition", "{1.000000,-25.000000}");	
	end
end

function LargeMap_ChangeButtonTip()
	local noChatActiveMode = Variable:GetVariable("NonChatActive");
	if noChatActiveMode == "1" then
		LargeMap_Qiehuan:SetToolTip("#{JPYD_130822_15}")
	else
		LargeMap_Qiehuan:SetToolTip("#{DTQH_090305_3}")
	end
end

function LargeMap_AskManorInfo()
--	Clear_XSCRIPT()
--		Set_XSCRIPT_Function_Name("OnAskMap")
--		Set_XSCRIPT_ScriptID(891063) 
--		Set_XSCRIPT_ParamCount(0)
--	Send_XSCRIPT()
end
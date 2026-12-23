--ð¯i tßþng tin tÑc hãy
local strMenPaiName =
{
	"Thiªu Lâm",
	"Minh Giáo",
	"Cái Bang",
	"Võ Ðang",
	"Nga Mi",
	"Tinh Túc",
	"Thiên Long",
	"Thiên S½n",
	"Tiêu Dao",
	"Tân thü",
	--10
	"Mµ Dung",
	"Ðß¶ng Môn",
	"ÐÕi T¯ng",
	"ÐÕi T¯ng",
	"ÐÕi T¯ng",
	"ÐÕi liêu",
	"ÐÕi liêu",
	"ÐÕi Lý",
	"Tây HÕ",
	"Phiên bang",
	--20
	"Mãng cái",
	"Di dân",
	"Lang nhân",
	"BÕch miêu",
	"H¡c miêu",
	"Tu La",
	"Vi®t næ",
	"Vi®t nam",
	"NgÕc th¥n",
	"Dã thú",
	--30
	"Løc lâm",
	"Yêu ma",
	"Thùng",
	"Trong bäo kh¯ tß½ng",
	"",
	"",
	"",
	"",
	"ÐÑa con",
	"",
	"",
	"",
	"",
	"",
	"",
	"",
	"",
	"Thiên Thu Ði®n",
	"B¤t Quy Lâm",
	"Vô Nhai Häi",
	--50
	"Viêm La Thiên",
	"Ng÷c Hoàng S½n",
	"Tây HÕ",
	"QuÖ C¯c",
	"Ðào Hoa Ðäo",
	"Tuy®t tình c¯c",
	"Ác nhân c¯c",
};
local nID_TaoHuaDao = 13 --??? 2019-11-26 17:29:10 ???
function TargetFrame_PreLoad()
	this:RegisterEvent("MAINTARGET_CHANGED")
	this:RegisterEvent("UNIT_HP");
	this:RegisterEvent("UNIT_MP");
	this:RegisterEvent("UNIT_TRANSFER_ENERGY");
	this:RegisterEvent("UNIT_RAGE");
	this:RegisterEvent("UNIT_LEVEL");
	this:RegisterEvent("UNIT_RELATIVE");
	this:RegisterEvent("MAINTARGET_OPEN")
	this:RegisterEvent("CHANGE_DIYFRAME")
	this:RegisterEvent("TARGETFRAME_GETTUJIAN");
	this:RegisterEvent("UI_SHOW_2DHEAD")	--??2D??
	this:RegisterEvent("MAINTARGET_BUFF_REFRESH");
	this:RegisterEvent("UPDATE_FAKE_OBJECT")
	this:RegisterEvent("UI_COMMAND")
end


local g_TargetGuid_Temp = 0

local g_TargetID = -1

function TargetFrame_OnLoad()
		g_ERenGuTargetUI = {
	{impactId = 9101, UI=TargetFrame_ERenSoulHit1, brightImage="set:CommonFrame39 image:ERenSoulHitTianDis",grayImage="set:CommonFrame39 image:ERenSoulHitTian",grayToolTip="#{ERJN_240902_10}",brightToolTip="#{ERJN_240902_07}"},
	{impactId = 9094, UI=TargetFrame_ERenSoulHit2, brightImage="set:CommonFrame39 image:ERenSoulHitDiDis",grayImage="set:CommonFrame39 image:ERenSoulHitDi",grayToolTip="#{ERJN_240902_11}",brightToolTip="#{ERJN_240902_08}"},
	{impactId = 9099, UI=TargetFrame_ERenSoulHit3, brightImage="set:CommonFrame39 image:ERenSoulHitMingDis",grayImage="set:CommonFrame39 image:ERenSoulHitMing",grayToolTip="#{ERJN_240902_12}",brightToolTip="#{ERJN_240902_09}"},
	{impactId = 9113, UI=TargetFrame_ERenSoulHit4, brightImage="set:UIIcons image:LeaderOpening",brightToolTip="#{ERJN_240902_13}"},
	{impactId = 9114, UI=TargetFrame_ERenSoulHit4, brightImage="set:CommonStaticImage image:MinimapZoomOut_Hover",brightToolTip="#{ERJN_240902_14}"},
	}

	for x=1,4 do   	
		g_ERenGuTargetUI[x].UI:Hide()		
	end
end

function TargetFrame_OnEvent(event)

	local nMenpai = Target:GetData( "MEMPAI" );
	if nID_TaoHuaDao == nMenpai then
		TargetFrame_SP:Hide()
		TargetFrame_GQ:Show()
	else
		TargetFrame_SP:Show()
		TargetFrame_GQ:Hide()
	end
	
	if ( event == "MAINTARGET_OPEN" ) then
		
		Shoujitujian_Icon:Hide()
		Shoujitujian_Animate:Hide()
		TargetFrame_MP:Show()
		TargetFrame_TP:Hide()
	
		TargetFrame_DataBack:Show();
		TargetFrame_DataBack2:Hide();
		TargetFrame_Update_Name_Team();
		TargetFrame_Update_HP_Team();
		TargetFrame_Update_MP_Team();
		TargetFrame_Update_TP_Team();
		TargetFrame_Update_Rage_Team();
		TargetFrame_Update_Level_Team();
		
		TargetFrame_UpdateShow2DHead()

		this:Show();
		return;
	end;
    
	if ( event == "MAINTARGET_CHANGED" ) then

		if(-1 == tonumber(arg0)) then
			g_TargetID = -1
			this:Hide();
			return;
		end;

		Shoujitujian_Icon:Hide()
		Shoujitujian_Animate:Hide()

		TargetFrame_MP:Show()
		TargetFrame_TP:Hide()

		if( Target:IsPresent()) then
			this:Show();
			TargetFrame_Update_Name();
			TargetFrame_Update_HP();
			TargetFrame_Update_MP();
			TargetFrame_Update_TP();
			TargetFrame_Update_Rage();
			TargetFrame_Update_Level();
			TargetFrame_UpdateShow2DHead()
		else
			if(Target:IsTargetTeamMember() ~= 0) then
				this:Show();
				TargetFrame_DataBack:Show();
				TargetFrame_DataBack2:Hide();
				TargetFrame_UpdateShow2DHead()
			else
				g_TargetID = -1
				this:Hide();
			end
		end
		return;
	end
    if (event == "UI_COMMAND" and tonumber(arg0) == 201812211) then --?????
		TargetFrame_UpdateCharHeadFrame(tonumber(Get_XParam_INT(0)))
    end

	if( (event == "TARGETFRAME_GETTUJIAN") and Target:IsPresent()) then
		TargetFrame_Update_ShoujiTuJian();
		return;
	end

	if( (event == "UNIT_MP") and Target:IsPresent()) then
		TargetFrame_Update_MP();
		return;
	end

	if( (event == "UNIT_TRANSFER_ENERGY") and Target:IsPresent()) then
		TargetFrame_Update_TP();
		return;
	end

	if( (event == "UNIT_HP") and Target:IsPresent()) then
		TargetFrame_Update_HP();
		return;
	end

	if( (event == "UNIT_RAGE") and Target:IsPresent()) then
		TargetFrame_Update_Rage();
		return;
	end

	if( (event == "UNIT_LEVEL") and Target:IsPresent()) then
		TargetFrame_Update_Level();
		return;
	end

	if( (event == "UNIT_RELATIVE") and Target:IsPresent()) then
		TargetFrame_Update_Name();
		return;
	end

	if ( event == "UI_SHOW_2DHEAD" ) then
		TargetFrame_UpdateShow2DHead()
		return
	end

end

function TargetFrame_Update_ShoujiTuJian()
--	local HPPercent = Target:GetHPPercent();
--	if HPPercent < 0.5 and HPPercent > 0 then
--		Shoujitujian_Animate:Show()
--		Shoujitujian_Icon:Show()
--	else
--		Shoujitujian_Animate:Hide()
--		Shoujitujian_Icon:Hide()
--	end
end

function TargetFrame_Update_Name()
	local txtColor="#cFFFFFF";
	if Target:GetData( "RELATIVE" ) == 2  then
		txtColor = "#W"
	else
		txtColor = "#R"
	end
	TargetFrame_NameBar : Show();
	local occupation = Target:GetData("OCCUPATION")


	if(occupation == -1) then
		TargetFrame_NameBar : SetImageColor("FF00FF00")
	elseif(occupation == 0) then
		TargetFrame_NameBar : SetImageColor("FFFFFFFF")
	elseif(occupation == 1) then
		TargetFrame_NameBar : SetImageColor("FFFF0000")
	end

	TargetFrame_Name:SetText( txtColor..Target:GetName());
	TargetFrame_Name:Show();

	local szIcon = Target : GetData("PORTRAIT");
	TargetFrame_Head_2D:SetProperty("Image", szIcon);
	--tång thêm phán ðoán møc tiêu thuµc tính thiªt kª
	--'süng''ngß¶i''±i''thú''mãng''tu''yêu'
	local nNpcType = Target:GetData( "TYPE" );
	TargetFrame_TypeIcon:SetProperty( "SetCurrentImage", "TypeName"..tostring( nNpcType ) );

	--1. Hæu häo
	--2. Trung l§p
	--3. Trân thú
	--4. Bình thß¶ng ð¸ch nhân
	--5. Tinh anh ð¸ch nhân
	--6. Ð¸ch quân boss
	local nNpcRelation = Target:GetData( "RELATION" );

	--cùng Tân môn phái
	local nNpcReputation = Target:GetData( "MEMPAI" );
  --	PushDebugMessage("nNpcReputation "..nNpcReputation)
	if( nNpcReputation == -1 ) then
		
	else
		--chú ý: N½i này là thñc b¤t ð¡c dî ð£c tä, cø th¬ tr¸ s¯ xin tham khäo hµ khách ðoan s¯ hi®u trung
		--Client\Game\Interface\GMGameInterface_Script_Character.cpp
		--INT Character: : GetData(LuaPlus: : LuaState* state) hàm s¯
		local strTip = ""
		if strMenPaiName[ nNpcReputation + 1 ] then 
		   strTip = strMenPaiName[ nNpcReputation + 1 ]
		end
		local npcReputationImageIndex = nNpcReputation
		if npcReputationImageIndex == 10 then --MR
			npcReputationImageIndex = 32
		elseif npcReputationImageIndex == 11 then--TM
			npcReputationImageIndex = 33
		elseif npcReputationImageIndex == 12 then --GG
            npcReputationImageIndex = 40
			strTip = "QuÖ C¯c"
        elseif npcReputationImageIndex == 13 then --THD
            npcReputationImageIndex = 41
			strTip = "Ðào Hoa Ðäo"
	    elseif npcReputationImageIndex == 14 then --JQG
		    npcReputationImageIndex = 42 
			strTip = "Tuy®t tình c¯c"
		elseif npcReputationImageIndex == 15 then --JQG
		    npcReputationImageIndex = 43 
			strTip = "Ác nhân c¯c"
		elseif nMenpai == 16 then --menpai16 Con Lon
			strTip = "Côn Lôn"
		elseif npcReputationImageIndex > 15 and npcReputationImageIndex <= 33 then
			npcReputationImageIndex = npcReputationImageIndex - 2
		elseif npcReputationImageIndex == 38 then
			npcReputationImageIndex = 34
		elseif npcReputationImageIndex >= 47 and npcReputationImageIndex <= 51 then
			npcReputationImageIndex = npcReputationImageIndex - 12
		elseif	npcReputationImageIndex == 52 then
			npcReputationImageIndex	= 16
		elseif  npcReputationImageIndex == 53 then
			npcReputationImageIndex	= 40
		elseif  npcReputationImageIndex >= 39 and npcReputationImageIndex <= 46 then
			npcReputationImageIndex	= 30									   
		end
		
 
		
		
		
		TargetFrame_CampFrame:SetProperty( "SetCurrentImage", "Reputation"..tostring( npcReputationImageIndex ) );
		TargetFrame_CampFrame:SetToolTip( strTip);
	end
	TargetFrame_UpdateCharHeadFrame(0);
	if nNpcReputation > 0 and nNpcReputation <= 12 then --???????????????
	    local TargetGuid = GetTargetPlayerGUID();
		if TargetGuid ~=nil  and TargetGuid ~= -1 then
			g_TargetGuid_Temp = TargetGuid
--			Clear_XSCRIPT();
--				Set_XSCRIPT_Function_Name("XYJCall");--XYJCall
--				Set_XSCRIPT_ScriptID(990000);
--				Set_XSCRIPT_Parameter(0,3002)
--				Set_XSCRIPT_Parameter(1,tonumber(TargetGuid))
--				Set_XSCRIPT_ParamCount(2)
--			Send_XSCRIPT();
		end
	elseif nNpcRelation ~= 3 and nNpcRelation ~= 4 and nNpcRelation ~= 5 and nNpcRelation ~= 6 then
        local TargetGuid = GetTargetPlayerGUID();
		if TargetGuid ~=nil  and TargetGuid ~= -1 then
			g_TargetGuid_Temp = TargetGuid
--			Clear_XSCRIPT();
--				Set_XSCRIPT_Function_Name("XYJCall");--XYJCall
--				Set_XSCRIPT_ScriptID(990000);
--				Set_XSCRIPT_Parameter(0,3002)
--				Set_XSCRIPT_Parameter(1,tonumber(TargetGuid))
--				Set_XSCRIPT_ParamCount(2)
--			Send_XSCRIPT();
		end		
	end
end
function TargetFrame_UpdateCharHeadFrame(headlace)
	if headlace > 0 then
		local iFrameType = DataPool:LuaFnGetExteriorFrameInfo(headlace, "Type")
		if iFrameType == 1 then
			TargetFrame_SelectCharHeadFrame:SetProperty("Image", "")
			TargetFrame_SelectCharHeadFrame:Hide()
			
			TargetFrame_Head_Animate:Show()
			local MyHeadFrameAnimate = DataPool:LuaFnGetExteriorFrameInfo(headlace, "FrameAnimate")
			TargetFrame_Head_Animate:SetProperty("Animate", tostring(MyHeadFrameAnimate))
		else
			TargetFrame_Head_Animate:SetProperty("Animate", "")
			TargetFrame_Head_Animate:Hide()

			TargetFrame_SelectCharHeadFrame:Show()
			local MyHeadFrameImage = DataPool:LuaFnGetExteriorFrameInfo(headlace, "FrameIcon")
			local IconFile = GetIconFullName(MyHeadFrameImage)
			TargetFrame_SelectCharHeadFrame:SetProperty("Image", IconFile)
		end
	else
		TargetFrame_SelectCharHeadFrame:SetProperty("Image", "")
		TargetFrame_Head_Animate:SetProperty("Animate", "")
		TargetFrame_Head_Animate:Hide()
	end
end

function TargetFrame_Update_HP()
	local nNpcRelation = Target:GetData( "RELATION" );
	if( tonumber( nNpcRelation ) == 6 ) then
		TargetFrame_DataBack:Hide();
		TargetFrame_DataBack2:Show();
		local hp = Target:GetHPPercent();
		TargetFrame_HP_Boss1:SetProgress( hp * 3, 1 );
		TargetFrame_HP_Boss2:SetProgress( ( hp - 0.33333 ) * 3, 1 );
		TargetFrame_HP_Boss3:SetProgress( ( hp - 0.66666 ) * 3, 1 );
		
	else
		TargetFrame_DataBack:Show();
		TargetFrame_DataBack2:Hide();
		TargetFrame_HP:SetProgress(Target:GetHPPercent(), 1);
		TargetFrame_Update_Name();
	end
	TargetFrame_Update_Buff()
	--sách tranh c¤t chÑa bi¬u hi®n
	TargetFrame_Update_ShoujiTuJian()
end

function TargetFrame_Update_MP()
	TargetFrame_MP:SetProgress(Target:GetMPPercent(), 1);
end

function TargetFrame_Update_TP()
	--t¥ng dß¾i chót s¯ hi®u ðãi tham khäo
	--TargetFrame_TP:SetProgress(Target:GetTPPercent(), 1);
end

function TargetFrame_Update_Rage()
	if Target:GetData( "MEMPAI" ) == nID_TaoHuaDao then
		TargetFrame_GQ:SetProgress(Target:GetRagePercent(), 1);
	else
		TargetFrame_SP:SetProgress(Target:GetRagePercent(), 1);
	end
end

function TargetFrame_Update_Level()

	local txtColor="#cFFFFFF";
	local level =  Target:GetData( "LEVEL" ) - Player:GetData( "LEVEL" );
	if( level > 5 ) then
		txtColor = "#R";
	elseif( level > 2 ) then
		txtColor = "#cff9000";
		--trß¾c kia là c9ccf00, cån cÑ dß½ng di®u cung c¤p Ðích. JpgsØa chæa
	elseif( level >= -2 ) then
		txtColor="#Y";
	elseif( level >= -5 ) then
		txtColor="#W"
	else
--		txtColor="#c4b4b4b";
--cån cÑ dß½ng di®u kh¦u thu§t sØa chæa
		txtColor="#W";
	end


	if( tonumber( Target:GetData("LEVEL" ) ) >= 200 ) then
		TargetFrame_LevelText:SetText(txtColor .."?");
	else
		TargetFrame_LevelText:SetText(txtColor .. tostring(Target:GetData("LEVEL" )));
	end
end

function TargetFrame_ArtLayout_Click()
	ShowContexMenu("other_player");
end

function GetTargetMenuGUID()
    return g_TargetGuid_Temp
end

-- bi¬u hi®n hæu ki®n thái ð½n
function TargetFrame_Show_Menu_Func()


	OpenTargetMenu();
end


function TargetFrame_Update_Name_Team()

	local strName = Target:TargetFrame_Update_Name_Team();
	local nMenpai = Target:TargetFrame_Update_Menpai_Team();
	TargetFrame_Name:SetText(strName);
	if( tonumber(nMenpai) == -1 ) then

	else
	    local strTip = strMenPaiName[ nMenpai + 1 ]
		local ReputationIndex = nMenpai
	    if nMenpai == 10 then --MR
			ReputationIndex = 32
		elseif nMenpai == 11 then--TM
			ReputationIndex = 33
		elseif nMenpai == 12 then --GG
            ReputationIndex = 40
			strTip = "QuÖ C¯c"
        elseif nMenpai == 13 then --THD
            ReputationIndex = 41
			strTip = "Ðào Hoa Ðäo"
	    elseif nMenpai == 14 then --JQG
		    ReputationIndex = 42 
			strTip = "Tuy®t tình c¯c"
		elseif nMenpai == 15 then --JQG
		    ReputationIndex = 43 
			strTip = "Ác nhân c¯c"
		elseif nMenpai == 16 then --menpai16 Con Lon
			strTip = "Côn Lôn"
	    end
 
		TargetFrame_CampFrame:SetProperty( "SetCurrentImage", "Reputation"..tostring( ReputationIndex ) );
		TargetFrame_CampFrame:SetToolTip( strTip );
	end
	if nID_TaoHuaDao == nMenpai then
		TargetFrame_SP:Hide()
		TargetFrame_GQ:Show()
	else
		TargetFrame_SP:Show()
		TargetFrame_GQ:Hide()
	end
	local strIcon = Target:TargetFrame_Update_Icon_Team();
	TargetFrame_Head_2D:SetProperty("Image", strIcon);
	TargetFrame_TypeIcon:SetProperty( "SetCurrentImage", "TypeName2" );
	g_TargetID = -1
	--Target:TargetFrame_Update_Model_Team();
	TargetFrame_UpdateShow2DHead()
end;

function TargetFrame_Update_HP_Team()

	local TeamHP = Target:TargetFrame_Update_HP_Team();
	TargetFrame_HP:SetProgress(TeamHP, 1);
end;

function TargetFrame_Update_MP_Team()

	local TeamMp = Target:TargetFrame_Update_MP_Team();
	TargetFrame_MP:SetProgress(TeamMp, 1);
end;

function TargetFrame_Update_TP_Team()

	--local TeamTp = Target:TargetFrame_Update_TP_Team();
	--TargetFrame_TP:SetProgress(TeamTp, 1);
end;

function TargetFrame_Update_Rage_Team()

	local TeamRange = Target:TargetFrame_Update_Rage_Team();
	local nMenpai = Target:GetData( "MEMPAI" );
	if nMenpai == nID_TaoHuaDao then
		TargetFrame_GQ:SetProgress(TeamRange, 1000);
	else
		TargetFrame_SP:SetProgress(TeamRange, 1000);
	end
	
end;

function TargetFrame_Update_Level_Team()

	local TeamLevel = Target:TargetFrame_Update_Level_Team();
	TargetFrame_LevelText:SetText(tostring(TeamLevel));
end;

function TargetFrame_Select_TargetOfTarget_Func()
    --SelectTargetOfTarget();
    PushDebugMessage("Không th¬ thu hoÕch ð¯i phß½ng møc tiêu.");
end;

function TargetFrame_Shoujitujian_Func()
	PushDebugMessage("Sách tranh công nång tÕm chßa m· ra");
end;

function TargetFrame_OnShow()
	PushEvent("SHOW_PHOENIXPLAINWAR_SCORE_S",2)
end

function	TargetFrame_Update_Name_Raid()
	local strName = Target:TargetFrame_Update_Name_Raid();
	local nMenpai = Target:TargetFrame_Update_Menpai_Raid();
	TargetFrame_Name:SetText(strName);
	if( tonumber(nMenpai) == -1 ) then

	else
		TargetFrame_CampFrame:SetProperty( "SetCurrentImage", "Reputation"..tostring( nMenpai ) );
		TargetFrame_CampFrame:SetToolTip( strMenPaiName[ nMenpai + 1 ] );
	end
	local strIcon = Target:TargetFrame_Update_Icon_Raid();
	TargetFrame_Head_2D:SetProperty("Image", strIcon)
	TargetFrame_TypeIcon:SetProperty( "SetCurrentImage", "TypeName2" );
	g_TargetID = -1
	Target:TargetFrame_Update_Model_Raid();
	TargetFrame_UpdateShow2DHead()
end;

function TargetFrame_Update_HP_Raid()

	local RaidHP = Target:TargetFrame_Update_HP_Raid();
	TargetFrame_HP:SetProgress(RaidHP, 1);
end;

function TargetFrame_Update_MP_Raid()

	local RaidMp = Target:TargetFrame_Update_MP_Raid();
	TargetFrame_MP:SetProgress(RaidMp, 1);
end;

function TargetFrame_Update_TP_Raid()
	--local RaidTp = Target:TargetFrame_Update_TP_Raid();
	--TargetFrame_TP:SetProgress(RaidTp, 1);
end;

function	TargetFrame_Update_Rage_Raid()

	local RaidRange = Target:TargetFrame_Update_Rage_Raid();
	local nMenpai = Target:GetData( "MEMPAI" );
	if nMenpai == nID_TaoHuaDao then
		TargetFrame_GQ:SetProgress(RaidRange, 1000);
	else
		TargetFrame_SP:SetProgress(RaidRange, 1000);
	end
	
end;

function	TargetFrame_Update_Level_Raid()

	local RaidLevel = Target:TargetFrame_Update_Level_Raid();
	TargetFrame_LevelText:SetText(tostring(RaidLevel));
end;

function  TargetFrame_UpdateShow2DHead()
	TargetFrame_Head_2D:Show()
	TargetFrame_TypeFrame:Hide()
	TargetFrame_TypeFrame_2D:Show()
	TargetFrame:SetProperty("UnifiedSize","{{0.000000,320.000000},{0.000000,107.000000}");
	TargetFrame2_BG:SetProperty("Image","set:CommonFrame18 image:TragetFrame");
	TargetFrame2_BG:SetProperty("UnifiedPosition","{{1.000000,-285.000000},{0.000000,1.000000}}");
	TargetFrame2_Image:SetProperty("UnifiedPosition","{{0.000000,0.000000},{0.000000,12.000000}}");
	TargetFrame_DataBack:SetProperty("UnifiedPosition","{{0.000000,24.000000},{0.000000,28.000000}}");
	TargetFrame_DataBack2:SetProperty("UnifiedPosition","{{0.000000,24.000000},{0.000000,28.000000}}");
	TargetFrame_NameBar:SetProperty("UnifiedPosition","{{0.000000,27.000000},{0.000000,14.000000}}");
	TargetFrame_CampFrame:SetProperty("UnifiedPosition","{{0.000000,100.000000},{0.000000,57.000000}}");
	TargetFrame_LevelText:SetProperty("UnifiedPosition","{{0.000000,164.000000},{0.000000,56.000000}}");
	TargetFrame_TypeIcon:SetProperty("UnifiedPosition","{{0.000000,192.000000},{0.000000,55.000000}}");	
end
	

function TargetFrame_Update_Buff()
	local selfMenpai = Player:GetData("MEMPAI")
	if selfMenpai ~= 15  then
		for x=1,4 do
			g_ERenGuTargetUI[x].UI:Hide()
		end
		return
	end
	local buff_num = Target:GetBuffNumber();
	local nBuffData = {0,0,0}
	if buff_num > 0 then 
		for i = 1,buff_num do 
			local szIconName,szTipInfo = Target:GetBuffIconNameByIndex(i-1);
			if szIconName == "FightSkillERenGu3_1" then 
				nBuffData[1] = 1
			end
			if szIconName == "FightSkillERenGu3_2" then 
				nBuffData[2] = 1
			end
			if szIconName == "FightSkillERenGu3_3" then 
				nBuffData[3] = 1
			end
		end
	end
	for x=1,3 do
		local haveImpact = nBuffData[x]
		g_ERenGuTargetUI[x].UI:Show()
		if(haveImpact ~= nil and haveImpact > 0) then
			g_ERenGuTargetUI[x].UI:SetProperty("Image", g_ERenGuTargetUI[x].grayImage)
			g_ERenGuTargetUI[x].UI:SetToolTip(g_ERenGuTargetUI[x].grayToolTip)
		else
			g_ERenGuTargetUI[x].UI:SetProperty("Image", g_ERenGuTargetUI[x].brightImage)
			g_ERenGuTargetUI[x].UI:SetToolTip(g_ERenGuTargetUI[x].brightToolTip)
		end
	end
end
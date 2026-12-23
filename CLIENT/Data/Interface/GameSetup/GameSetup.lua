local g_PreAlpha = "0.8";
local g_Track_PreAlpha = "1.0";

--- bäo t°n trß¾c m£t thiªt trí
local curGameSetupBackup = {}

--===============================================
-- PreLoad()
--===============================================
function GameSetup_PreLoad()

	this:RegisterEvent("TOGLE_GAMESETUP",true);

	this:RegisterEvent("TOGLE_INPUTSETUP",false);
	this:RegisterEvent("TOGLE_SYSTEMFRAME",false);
	this:RegisterEvent("TOGLE_SOUNDSETUP",false);
	this:RegisterEvent("TOGLE_VIEWSETUP",false);
	this:RegisterEvent("TOGLE_CONTROLMODE",false)
	this:RegisterEvent("SHOW_TRANSFIGURATION_SKILL",false);

	this:RegisterEvent("CHANGE_GAME_SETUP",false);
	this:RegisterEvent("CLOSE_SETUP_WINDOW",false);

	--TiuSong - duy mî hãy ph¯i trí
	this:RegisterEvent("TOGLE_VIEWSETUP_WM",false);
	this:RegisterEvent("TOGLE_INPUTSETUP_WM",false)
end

--===============================================
-- OnLoad()
--===============================================
function GameSetup_OnLoad()
	GameSetup_ChatBkg_Slider:SetProperty( "DocumentSize","1" );
	GameSetup_ChatBkg_Slider:SetProperty( "PageSize","0.1" );
	GameSetup_ChatBkg_Slider:SetProperty( "StepSize","0.1" );
	GameSetup_TrackBkg_Slider:SetProperty( "DocumentSize","1" );
	GameSetup_TrackBkg_Slider:SetProperty( "PageSize","0.0" );
	GameSetup_TrackBkg_Slider:SetProperty( "StepSize","0.1" );
end

--===============================================
-- OnEvent()
--===============================================
function GameSetup_OnEvent(event)

	if ( event == "TOGLE_GAMESETUP" ) then
		local setupUnionPos = Variable:GetVariable("SetupUnionPos");
		if(setupUnionPos ~= nil) then
			GameSetup_Frame:SetProperty("UnifiedPosition", setupUnionPos);
		end

        --- m²i l¥n Tá Khai nên m£t biên, ð«u trß¾c v¾i trß¾c m£t bi¬u hi®n thiªt trí tiªn hành mµt chút dành trß¾c
        GameSetup_Save_Cur_Setup()

		GameSetup_MenuButtons_Reset()
		this:Show();
		local old = {SystemSetup:GameGetData()};
		g_PreAlpha = tostring(old[10]);
		g_Track_PreAlpha = tostring(old[17]);
		GameSetup_UpdateFrame();

        --- thiªt trí không có gì s¯ li®u sØa chæa
        GameSetup_Set_Setup_UnChanged()

	elseif(event == "TOGLE_VIEWSETUP" and this:IsVisible()) then
		SystemSetup:SetIsConfigChanged( 0 )
		GameSetup_Cancel_Clicked();
	elseif(event == "TOGLE_VIEWSETUP_WM" and this:IsVisible()) then
		SystemSetup:SetIsConfigChanged( 0 )
		GameSetup_Cancel_Clicked();

	elseif(event == "TOGLE_SYSTEMFRAME" and this:IsVisible()) then
        SystemSetup:SetIsConfigChanged( 0 )
		GameSetup_Cancel_Clicked();

	elseif(event == "TOGLE_SOUNDSETUP" and this:IsVisible()) then
        SystemSetup:SetIsConfigChanged( 0 )
		GameSetup_Cancel_Clicked();

	elseif(event == "TOGLE_INPUTSETUP" and this:IsVisible() ) then
        SystemSetup:SetIsConfigChanged( 0 )
		GameSetup_Cancel_Clicked();
	elseif(event == "TOGLE_INPUTSETUP_WM" and this:IsVisible()) then
		SystemSetup:SetIsConfigChanged( 0 )
		GameSetup_Cancel_Clicked()

	elseif (event == "TOGLE_CONTROLMODE") then
		SystemSetup:SetIsConfigChanged( 0 )
		GameSetup_Cancel_Clicked()

	elseif event == "SHOW_TRANSFIGURATION_SKILL" then
		if arg0 == "2" then
			GameSetup_FunctionBar_2:SetCheck(0)
			GameSetup_FunctionBar_2:Disable()
		elseif arg0 == "0" then
			local n1,n2,n3,n4,n5,n6,n7,n8,n9,f10,n11,n12,n13,n14,n15,n16,f17,n18,n19,n20,n21,n22,n23,n24,n25,n26,n27,n28,n29,n30,n31,n32,n33,n34,n35,n36,n37 = SystemSetup:GameGetData();
			GameSetup_FunctionBar_2:Enable()
			GameSetup_FunctionBar_2:SetCheck(n24)
		end
	elseif event == "RETRIEVE_GAME_SETUP" then
        GameSetup_Retrieve_Setup()
    elseif event == "CHANGE_GAME_SETUP" then
        if ( tonumber(arg0) == 0 ) then
            GameSetup_YingYong_Clicked()
        else
            GameSetup_Retrieve_Setup()
        end
    elseif event == "CLOSE_SETUP_WINDOW" then
        this:Hide()
	end

end


--===============================================
-- UpdateFrame()
--===============================================
function GameSetup_UpdateFrame()

	local n1,n2,n3,n4,n5,n6,n7,n8,n9,f10,n11,n12,n13,n14,n15,n16,f17,n18,n19,n20,n21,n22,n23,n24,n25,n26,n27,n28,n29,n30,n31,n32,n33,n34,n35,n36,n37 = SystemSetup:GameGetData();

	GameSetup_Item1					:SetCheck(n1);				-- ??????
	GameSetup_Item2					:SetCheck(n2);				-- ??????
	GameSetup_Item3					:SetCheck(n3);				-- ???????
	GameSetup_Item4					:SetCheck(n4);				-- ????
	GameSetup_Item5					:SetCheck(n5);				-- ??????
	GameSetup_Item6					:SetCheck(n6);				-- ???????
	GameSetup_Item7					:SetCheck(n7);				-- ??????
	GameSetup_Item8					:SetCheck(n8);				-- ??????
	GameSetup_Item9					:SetCheck(n9);				-- ?????
	GameSetup_ChatBkg_Slider		:SetPosition(f10);			-- ???????
	GameSetup_Item11				:SetCheck(n11);				-- ???????
	GameSetup_Lock					:SetCheck(n12);				-- ?????
																-- ðóng cØa ngß¶i ch½i trang phøc m¯t bi¬u hi®n
	GameSetup_ChatItem				:SetCheck(n15);				-- ???????
	GameSetup_TeamFollow			:SetCheck(n16);				-- ????????
	GameSetup_TrackBkg_Slider		:SetPosition(f17);			-- ???????????
	--GameSetup_Item12				:SetCheck(n18);				-- cñ tuy®t ðàm ðÕo ðµng tác
	GameSetup_FunctionBar_3			:SetCheck(n18)
	GameSetup_EquipCompare			:SetCheck(n19);				--????
	GameSetup_EquipCompareAttr		:SetCheck(n20);				--??????
---	GameSetup_DynamicView			:SetCheck(n21);				-- cñ tuy®t cho ngß¶i khác gæi ði SNStin tÑc
---	GameSetup_DynamicRemind			:SetCheck(n22);				-- cñ tuy®t nh§n SNS
	GameSetup_ClosePetPaoPao		:SetCheck(n23);				-- ??????
	GameSetup_FunctionBar_2			:SetCheck(n24);				--?????????
	

	GameSetup_FunctionBar_2:SetCheck(0) ;
	GameSetup_FunctionBar_2:Disable()
	
	--GameSetup_CloseSceneView: SetCheck(n25);     -- camera dÕo ch½i ch¯t m·
	--GameSetup_2DHead:SetCheck(n26);						--2D hình cái ð¥u hình thÑc
	-- GameSetup_MenPaiJinJie: SetCheck(n27)   -- môn phái tiªn giai ðµng tác
	GameSetup_HuoDongTiShi:SetCheck(n29)
	GameSetup_WeaponOnBack:SetCheck(n30)
	GameSetup_cooltime:SetCheck(n31)
	GameSetup_leverup:SetCheck(n32)

	GameSetup_Aggregate:SetCheck(n33)
	--GameSetup_ShowNotice:SetCheck(n34)
	GameSetup_BugSubmit:SetCheck(n35)
	
	---GameSetup_AciontSet:SetCheck(n36)
	
	GameSetup_FlyRide:SetCheck(n37)


	--duy mî hãy trung che d¤u"ðàm ðÕo hình thÑc"thiªt trí hÕng, t× thao tác hình thÑc m£t biên kh¯ng chª, c¦n kinh ði¬n hãy có sÇn
	--duy mî hãy trung không · phân chia tiªn giai ðµng tác cùng bình thß¶ng ðµng tác, th¯ng nh¤t làm mµt bµ ðµng tác
	
		GameSetup_WeaponOnBack:Hide()
		GameSetup_WeaponOnBack_Text:Hide()

end

--===============================================
-- GameSetup_Accept
-- xác ð¸nh
--===============================================
function GameSetup_Accept_Clicked()
	GameSetup_YingYong_Clicked()
	this:Hide();
end

--===============================================
-- GameSetup_Cancel
-- hüy bö
--===============================================
function GameSetup_Cancel_Clicked()

	GameSetup_ChatBkg_Slider:SetPosition(g_PreAlpha);
	Talk:HandleMainBarAction("chatbkg",g_PreAlpha);
	DataPool:HandleGameSetupAction(g_Track_PreAlpha);

    GameSetup_Close_Clicked()

end

--===============================================
-- GameSetup_DefaultSetting
-- tr¸ li®u cam ch¸u
--===============================================
function GameSetup_Default_Clicked()

	GameSetup_Item1						:SetCheck(0);							-- ??????
	GameSetup_Item2						:SetCheck(0);             -- ??????
	GameSetup_Item3						:SetCheck(1);             -- ???????
	GameSetup_Item4						:SetCheck(0);             -- ????
	GameSetup_Item5						:SetCheck(0);             -- ??????
	GameSetup_Item6						:SetCheck(0);             -- ???????
	GameSetup_Item7						:SetCheck(0);             -- ??????
	GameSetup_Item8						:SetCheck(0);             -- ??????
	GameSetup_Item9						:SetCheck(0);             -- ?????
	GameSetup_ChatBkg_Slider	:SetPosition(1);       		-- ???????
	GameSetup_Item11					:SetCheck(0);							-- ???????
	GameSetup_Lock						:SetCheck(0);             -- ?????
	GameSetup_ChatItem				:SetCheck(0);             -- ???????
	GameSetup_TeamFollow			:SetCheck(0);							-- ????????
	GameSetup_TrackBkg_Slider	:SetPosition(1);					-- ???????????
	GameSetup_Item12					:SetCheck(0);							-- ??????
	GameSetup_EquipCompare		:SetCheck(1) ;
	GameSetup_EquipCompareAttr	:SetCheck(1);				--??????
	---GameSetup_DynamicView:SetCheck(0);
	---GameSetup_DynamicRemind:SetCheck(0);
	GameSetup_ClosePetPaoPao:SetCheck(0);							-- ??????
	GameSetup_FunctionBar_2:SetCheck(0)
	GameSetup_FunctionBar_3:SetCheck(0)
	--GameSetup_CloseSceneView:SetCheck(0)							-- camera dÕo ch½i
	--GameSetup_2DHead:SetCheck(1)											-- 2D hình cái ð¥u hình thÑc
	-- GameSetup_MenPaiJinJie: SetCheck(0)                       -- môn phái tiªn giai ðµng tác bi¬u hi®n
	GameSetup_HuoDongTiShi:SetCheck(1)                          --??????
	GameSetup_cooltime:SetCheck(0)
	GameSetup_leverup:SetCheck(0)

	GameSetup_Aggregate:SetCheck(1)      --??????
	--GameSetup_ShowNotice:SetCheck(1)
	GameSetup_BugSubmit:SetCheck(1)
	---GameSetup_AciontSet:SetCheck(1)
	GameSetup_FlyRide:SetCheck(0)
	
    GameSetup_Set_Setup_Changed()
end

--===============================================
-- GameSetup_ChatBkg_Slider
-- thiªt trí ðàm ðÕo b¯i cänh trong su¯t ðµ
--===============================================
function GameSetup_ChatBkg_Change()
	local pos = GameSetup_ChatBkg_Slider:GetPosition();
	Talk:HandleMainBarAction("chatbkg",pos);
    GameSetup_Set_Setup_Changed()
end

function GameSetup_TrackBkg_Change()
	local pos = GameSetup_TrackBkg_Slider:GetPosition();
	DataPool:HandleGameSetupAction(pos);
    GameSetup_Set_Setup_Changed()
end

function GameSetup_ViewSetup_Clicked()
	Variable:SetVariable("SetupUnionPos", GameSetup_Frame:GetProperty("UnifiedPosition"), 1);

    if 1 == SystemSetup:GetIsConfigChanged() then
        GameSetup_YingYong_Clicked()
    end
        SystemSetup:ViewSetup()

end

function GameSetup_SoundSetup_Clicked()
	Variable:SetVariable("SetupUnionPos", GameSetup_Frame:GetProperty("UnifiedPosition"), 1);

    if 1 == SystemSetup:GetIsConfigChanged() then
        GameSetup_YingYong_Clicked()
    end
        SystemSetup:SoundSetup();

end

function GameSetup_GameSetup_Clicked()

end

function GameSetup_AcceSetup_Clicked()
	Variable:SetVariable("SetupUnionPos", GameSetup_Frame:GetProperty("UnifiedPosition"), 1);

    if 1 == SystemSetup:GetIsConfigChanged() then
        GameSetup_YingYong_Clicked()
    end
        SystemSetup:InputSetup();

end

function GameSetup_WASD_Clicked()

	Variable:SetVariable("SetupUnionPos", GameSetup_Frame:GetProperty("UnifiedPosition"), 1);
    if 1 == SystemSetup:GetIsConfigChanged() then
        GameSetup_YingYong_Clicked()
    end
        SystemSetup:ControlModeSetup();
end

function GameSetup_MenuButtons_Reset()
	GameSetup_MenuBox_ViewSetup	:SetCheck(0)
	GameSetup_MenuBox_SoundSetup:SetCheck(0)
	GameSetup_MenuBox_GameSetup	:SetCheck(1)
	GameSetup_MenuBox_AcceSetup	:SetCheck(0)
   
	GameSetup_MenuBox_WASD:Hide()
	
end

function GameSetup_YingYong_Clicked()
    if 0 == SystemSetup:GetIsConfigChanged( ) then
        return
    end

    local n1,n2,n3,n4,n5,n6,n7,n8,n9,f10,n11,n12,n13,n14,n15,n16,f17,n18,n31,n34,n21 = SystemSetup:GameGetData();

	n1 = GameSetup_Item1:GetCheck();									-- ??????
	n2 = GameSetup_Item2:GetCheck();                  -- ??????
	n3 = GameSetup_Item3:GetCheck();                  -- ???????
	n4 = GameSetup_Item4:GetCheck();                  -- ????
	n5 = GameSetup_Item5:GetCheck();                  -- ??????
	n6 = GameSetup_Item6:GetCheck();                  -- ???????
	n7 = GameSetup_Item7:GetCheck();                  -- ??????
	n8 = GameSetup_Item8:GetCheck();                  -- ??????
	n9 = GameSetup_Item9:GetCheck();                  -- ?????
	f10 = GameSetup_ChatBkg_Slider:GetPosition();     -- ???????
	n11 = GameSetup_Item11:GetCheck();                -- ???????
	n12 = GameSetup_Lock:GetCheck();                  -- ?????
	n15 = GameSetup_ChatItem:GetCheck();              -- ???????
	n16 = GameSetup_TeamFollow:GetCheck();				-- ????????
	f17 = GameSetup_TrackBkg_Slider:GetPosition();		-- ???????????
	n18 = GameSetup_FunctionBar_3:GetCheck();					-- ??????
	n19 = 0
	n20 = 0
	n21 = 0 ---GameSetup_DynamicView:GetCheck();
	n22 = 0 ---GameSetup_DynamicRemind:GetCheck();
	n23 = 0
	-- if DataPool:GetTrans() ~= 1 then
		-- n24	= GameSetup_FunctionBar_2:GetCheck()
		-- n28 = GameSetup_FunctionBar_3:GetCheck()
	-- end

	--n25 = GameSetup_CloseSceneView:GetCheck()
	n26 = 1 --GameSetup_2DHead:GetCheck()
	n27 = 0 --GameSetup_MenPaiJinJie:GetCheck()  --????
	n29 = 0
	n30	= 0
	n31 = GameSetup_cooltime:GetCheck()  --????
	n32 = 0
	n33 = 0
	n34 = 0 --GameSetup_ShowNotice:GetCheck()
	n35 = 0--GameSetup_FunctionBar_4:GetCheck()--???
	n36 = 0 ----GameSetup_AciontSet:GetCheck()
	n37 = 0
	SystemSetup:SaveGameSetup(n1,n2,n3,n4,n5,n6,n7,n8,n9,tonumber(f10),n11,n12,n13,n14,n15,n16,f17,n18,n31,n34,n35,n21)
	
	g_PreAlpha = f10;
	g_Track_PreAlpha = f17;

    GameSetup_YingYong:Disable()
    SystemSetup:SetIsConfigChanged( 0 )

    PushDebugMessage( "#{XTSZYH_111220_10}" )
end

function GameSetup_Save_Cur_Setup()
    curGameSetupBackup[1],
    curGameSetupBackup[2],
    curGameSetupBackup[3],
    curGameSetupBackup[4],
    curGameSetupBackup[5],
    curGameSetupBackup[6],
    curGameSetupBackup[7],
    curGameSetupBackup[8],
    curGameSetupBackup[9],
    curGameSetupBackup[10],
    curGameSetupBackup[11],
    curGameSetupBackup[12],
    curGameSetupBackup[13],
    curGameSetupBackup[14],
    curGameSetupBackup[15],
    curGameSetupBackup[16],
    curGameSetupBackup[17],
    curGameSetupBackup[18],
    curGameSetupBackup[19],
    curGameSetupBackup[20],
    curGameSetupBackup[21],
    curGameSetupBackup[22],
    curGameSetupBackup[23],
    curGameSetupBackup[24],
    curGameSetupBackup[25],
    curGameSetupBackup[26],
    curGameSetupBackup[27],
    curGameSetupBackup[28],
	curGameSetupBackup[29],
	curGameSetupBackup[30],
	curGameSetupBackup[31],
	curGameSetupBackup[32],
	curGameSetupBackup[33], 
	curGameSetupBackup[34], 
	curGameSetupBackup[35],
	curGameSetupBackup[36],
	curGameSetupBackup[37] = SystemSetup:GameGetData()
end

function GameSetup_Retrieve_Setup()
    SystemSetup:SaveGameSetup(
    curGameSetupBackup[1],
    curGameSetupBackup[2],
    curGameSetupBackup[3],
    curGameSetupBackup[4],
    curGameSetupBackup[5],
    curGameSetupBackup[6],
    curGameSetupBackup[7],
    curGameSetupBackup[8],
    curGameSetupBackup[9],
    curGameSetupBackup[10],
    curGameSetupBackup[11],
    curGameSetupBackup[12],
    curGameSetupBackup[13],
    curGameSetupBackup[14],
    curGameSetupBackup[15],
    curGameSetupBackup[16],
    curGameSetupBackup[17],
    curGameSetupBackup[18],
    curGameSetupBackup[19],
    curGameSetupBackup[20],
    curGameSetupBackup[21],
    curGameSetupBackup[22],
    curGameSetupBackup[23],
    curGameSetupBackup[24],
    curGameSetupBackup[25],
    curGameSetupBackup[26],
    curGameSetupBackup[27],
    curGameSetupBackup[28],
    curGameSetupBackup[29],
	curGameSetupBackup[30],
	curGameSetupBackup[31],
	curGameSetupBackup[32],
	curGameSetupBackup[33],
	curGameSetupBackup[34],
	curGameSetupBackup[35],
	curGameSetupBackup[36],
	curGameSetupBackup[37])
end

function GameSetup_Set_Setup_Changed()
    SystemSetup:SetIsConfigChanged( 1 )
	GameSetup_YingYong:Enable()
end

function GameSetup_Close_Clicked()
    if 1 == SystemSetup:GetIsConfigChanged() then
        GameSetup_Retrieve_Setup()
        GameSetup_Set_Setup_UnChanged()
    end
        this:Hide()
end

--- index n½i này chính là cung c¤p cái tiªp l¶i d­ dàng cho v« sau m· rµng mà thôi
function GameSetup_CheckSetting_Clicked(index)
    GameSetup_Set_Setup_Changed()
end

function GameSetup_Set_Setup_UnChanged()
    --- thiªt trí trß¾c m£t không có gì sØa chæa
    SystemSetup:SetIsConfigChanged( 0 )
	--- bøi hoá ðiªu Ñng døng cái nút
	GameSetup_YingYong:Disable()
end

-- s¯ li®u trong ao ð¸nh nghîa trang b¸ s¯ li®u.
--HEQUIP_WEAPON		=0,		//vû khí	WEAPON
--HEQUIP_CAP			=1,		//mû	DEFENCE
--HEQUIP_ARMOR		=2,		//Y Phøc	DEFENCE
--HEQUIP_CUFF			=3,		//cái bao tay	DEFENCE
--HEQUIP_BOOT			=4,		//hài	DEFENCE
--HEQUIP_SASH			=5,		//ðai lßng	ADORN
--HEQUIP_RING			=6,		//gi¾i tØ	ADORN
--HEQUIP_NECKLACE	=7,		//vòng c±	ADORN
--HEQUIP_DARK		=8,		//kÜ th×a ----ðã sØa chæa Vi ám khí by houzhifang
--HEQUIP_BAG			=9,		//b÷c hành lý                             Hµ Phù
--HEQUIP_BOX			=10,	//tß½ng cách
--HEQUIP_RING_2		=11,	//ngß¶i thÑ hai nhçn	ADORN
--HEQUIP_CHARM		=12,	//Hµ Phù	            ADORN
--HEQUIP_CHARM_2		=13,	//ngß¶i thÑ hai Hµ Phù	    ADORN
--HEQUIP_WRIST		=14,	//Hµ Uy­n	DEFENCE
--HEQUIP_SHOULDER		=15,	//Hµ Kiên	DEFENCE
--HEQUIP_DRESS		=16,	//trang phøc m¯t


--------------------------------------------------------------------------------
-- trang b¸ cái nút s¯ li®u ð¸nh nghîa
--
local  g_WEAPON;		--??
local  g_ARMOR;			--??
local  g_CAP;			--??
local  g_CUFF;			--??
local  g_BOOT;			--?
local  g_RING;			--??
local  g_SASH;			--??
local  g_NECKLACE;		--??
local  g_Dark;			--??---??????
local  g_Charm;			-- ??
local  g_Charm2;		-- ??2
local  g_Shoulder;		-- ??
local  g_Glove;			-- ??
local  g_Ring2;			-- ??2
local  g_LongWen;		-- ??
local  g_RL;			--????

local g_Cur_Name = "";
local g_TargetEquip_Cur_ZoneWorldId = -1
local g_objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;
local g_PlayerID = 0

local g_TargetEquip_Frame_UnifiedPosition;

local g_TargetEquip_Gem_Check_Buttons_red   = {}  --- ?????????
local g_TargetEquip_Gem_Check_Buttons_green = {}  --- ?????????
local g_TargetEquip_Gem_Check_Buttons_BK    = {}  --- ????????????
local g_TargetEquip_Gem_Contain_Num         = 16

local m_EnchanceLevel =  { 360 , 480 , 600 , 720}

local m_ZhiZunAnimate = {}
local g_TargetEquip_VIP =
{
    [1] = {"set:Pretty01 image:Normal_1","set:Pretty01 image:Pushed_1","set:Pretty01 image:Hover_1"},
    [2] = {"set:Pretty01 image:Normal_2","set:Pretty01 image:Pushed_2","set:Pretty01 image:Hover_2"},
    [3] = {"set:Pretty01 image:Normal_3","set:Pretty01 image:Pushed_3","set:Pretty01 image:Hover_3"},
    [4] = {"set:Pretty01 image:Normal_4","set:Pretty01 image:Pushed_4","set:Pretty01 image:Hover_4"},
    [5] = {"set:Pretty01 image:Normal_5","set:Pretty01 image:Pushed_5","set:Pretty01 image:Hover_5"},
    [6] = {"set:Pretty01 image:Normal_6","set:Pretty01 image:Pushed_6","set:Pretty01 image:Hover_6"},
    [7] = {"set:Pretty01 image:Normal_7","set:Pretty01 image:Pushed_7","set:Pretty01 image:Hover_7"},
    [8] = {"set:Pretty01 image:Normal_8","set:Pretty01 image:Pushed_8","set:Pretty01 image:Hover_8"},
    [9] = {"set:Pretty01 image:Normal_9","set:Pretty01 image:Pushed_9","set:Pretty01 image:Hover_9"},
    [10] = {"set:Pretty01 image:Normal_10","set:Pretty01 image:Pushed_10","set:Pretty01 image:Hover_10"},
}

local 	g_ElementsValueName = {
	
	[ 1 ] = { 
		"#{ZZZB_150811_166}",
		"#{ZZZB_150811_167}",
		"#{ZZZB_150811_168}",
		"#{ZZZB_150811_169}",
	},
	
	[ 2 ] = { 
		"#{ZZZB_150811_172}",
		"#{ZZZB_150811_173}",
		"#{ZZZB_150811_174}",
		"#{ZZZB_150811_175}",
		"#{ZZZB_150811_176}",
		"#{ZZZB_150811_177}",
		"#{ZZZB_150811_178}",
		"#{ZZZB_150811_179}",
	},
	
	[ 3 ] = { 
		"#{ZYYH_120824_19}",
	},
	
	[ 4 ] = { 
		"#{ZZZB_150811_182}",
		"#{ZZZB_150811_183}",
	},
	
	[ 5 ] = { 
		"#{ZYYH_120824_18}",
	},

}

local g_TargetEquip_BW_Level = 
{
[1] = {level=80, name= "#{BWPH_180815_03}"},
[2] = {level=90, name= "#{BWPH_180815_04}"},
[3] = {level=110, name= "#{BWPH_180815_05}"},
}

local g_TargetEquip_BW_Dw1_Name = 
{
[1] = "#{BWDH_180804_131}",
[2] = "#{BWDH_180804_132}",
[3] = "#{BWDH_180804_133}",
[4] = "#{BWDH_180804_134}",
[5] = "#{BWDH_180804_135}",
[6] = "#{BWDH_180804_136}",
}

local g_TargetEquip_BW_Dw2_Name = 
{
[1] = "#{BWDH_180804_141}",
[2] = "#{BWDH_180804_140}",
[3] = "#{BWDH_180804_139}",
[4] = "#{BWDH_180804_138}",
[5] = "#{BWDH_180804_137}",
}

local g_TargetEquip_BW_Dw2_NameYellow = 
{
[1] = "#{BWDH_180804_175}",
[2] = "#{BWDH_180804_174}",
[3] = "#{BWDH_180804_173}",
[4] = "#{BWDH_180804_172}",
[5] = "#{BWDH_180804_171}",
}

local g_TargetEquip_BW_Image = 
{
[1] = 
	{
		[1] = {HoverImage="set:BW_Match1 image:Eagle01_Hover", NormalImage="set:BW_Match1 image:Eagle01_Normal", PushedImage="set:BW_Match1 image:Eagle01_Pushed",},
		[2] = {HoverImage="set:BW_Match2 image:Eagle02_Hover", NormalImage="set:BW_Match2 image:Eagle02_Normal", PushedImage="set:BW_Match2 image:Eagle02_Pushed",},
		[3] = {HoverImage="set:BW_Match2 image:Eagle03_Hover", NormalImage="set:BW_Match2 image:Eagle03_Normal", PushedImage="set:BW_Match2 image:Eagle03_Pushed",},
		[4] = {HoverImage="set:BW_Match2 image:Eagle04_Hover", NormalImage="set:BW_Match2 image:Eagle04_Normal", PushedImage="set:BW_Match2 image:Eagle04_Pushed",},
		[5] = {HoverImage="set:BW_Match2 image:Eagle05_Hover", NormalImage="set:BW_Match2 image:Eagle05_Normal", PushedImage="set:BW_Match2 image:Eagle05_Pushed",},
--		[6] = {HoverImage="set:BW_Match2 image:Eagle06_Hover", NormalImage="set:BW_Match2 image:Eagle06_Normal", PushedImage="set:BW_Match2 image:Eagle06_Pushed",},
		[6] = {HoverImage="set:BW_Match2 image:Eagle07_Hover", NormalImage="set:BW_Match2 image:Eagle07_Normal", PushedImage="set:BW_Match2 image:Eagle07_Pushed",},
	},
	
[2] = 
	{
		[1] = {HoverImage="set:BW_Match2 image:Tiger01_Hover", NormalImage="set:BW_Match2 image:Tiger01_Normal", PushedImage="set:BW_Match2 image:Tiger01_Pushed",},
		[2] = {HoverImage="set:BW_Match2 image:Tiger02_Hover", NormalImage="set:BW_Match2 image:Tiger02_Normal", PushedImage="set:BW_Match2 image:Tiger02_Pushed",},
		[3] = {HoverImage="set:BW_Match2 image:Tiger03_Hover", NormalImage="set:BW_Match2 image:Tiger03_Normal", PushedImage="set:BW_Match2 image:Tiger03_Pushed",},
		[4] = {HoverImage="set:BW_Match3 image:Tiger04_Hover", NormalImage="set:BW_Match3 image:Tiger04_Normal", PushedImage="set:BW_Match3 image:Tiger04_Pushed",},
		[5] = {HoverImage="set:BW_Match3 image:Tiger05_Hover", NormalImage="set:BW_Match3 image:Tiger05_Normal", PushedImage="set:BW_Match3 image:Tiger05_Pushed",},
--		[6] = {HoverImage="set:BW_Match3 image:Tiger06_Hover", NormalImage="set:BW_Match3 image:Tiger06_Normal", PushedImage="set:BW_Match3 image:Tiger06_Pushed",},
		[6] = {HoverImage="set:BW_Match3 image:Tiger07_Hover", NormalImage="set:BW_Match3 image:Tiger07_Normal", PushedImage="set:BW_Match3 image:Tiger07_Pushed",},
	},
	
[3] = 
	{
		[1] = {HoverImage="set:BW_Match1 image:Dragon01_Hover", NormalImage="set:BW_Match1 image:Dragon01_Normal", PushedImage="set:BW_Match1 image:Dragon01_Pushed",},
		[2] = {HoverImage="set:BW_Match1 image:Dragon02_Hover", NormalImage="set:BW_Match1 image:Dragon02_Normal", PushedImage="set:BW_Match1 image:Dragon02_Pushed",},
		[3] = {HoverImage="set:BW_Match1 image:Dragon03_Hover", NormalImage="set:BW_Match1 image:Dragon03_Normal", PushedImage="set:BW_Match1 image:Dragon03_Pushed",},
		[4] = {HoverImage="set:BW_Match1 image:Dragon04_Hover", NormalImage="set:BW_Match1 image:Dragon04_Normal", PushedImage="set:BW_Match1 image:Dragon04_Pushed",},
		[5] = {HoverImage="set:BW_Match1 image:Dragon05_Hover", NormalImage="set:BW_Match1 image:Dragon05_Normal", PushedImage="set:BW_Match1 image:Dragon05_Pushed",},
--		[6] = {HoverImage="set:BW_Match1 image:Dragon06_Hover", NormalImage="set:BW_Match1 image:Dragon06_Normal", PushedImage="set:BW_Match1 image:Dragon06_Pushed",},
		[6] = {HoverImage="set:BW_Match1 image:Dragon07_Hover", NormalImage="set:BW_Match1 image:Dragon07_Normal", PushedImage="set:BW_Match1 image:Dragon07_Pushed",},
	},
}

local g_TargetEquip_PrettyImage =
{
    [1] = {"set:Pretty01 image:Normal_1","set:Pretty01 image:Pushed_1","set:Pretty01 image:Hover_1"},
    [2] = {"set:Pretty01 image:Normal_2","set:Pretty01 image:Pushed_2","set:Pretty01 image:Hover_2"},
    [3] = {"set:Pretty01 image:Normal_3","set:Pretty01 image:Pushed_3","set:Pretty01 image:Hover_3"},
    [4] = {"set:Pretty01 image:Normal_4","set:Pretty01 image:Pushed_4","set:Pretty01 image:Hover_4"},
    [5] = {"set:Pretty01 image:Normal_5","set:Pretty01 image:Pushed_5","set:Pretty01 image:Hover_5"},
    [6] = {"set:Pretty01 image:Normal_6","set:Pretty01 image:Pushed_6","set:Pretty01 image:Hover_6"},
    [7] = {"set:Pretty01 image:Normal_7","set:Pretty01 image:Pushed_7","set:Pretty01 image:Hover_7"},
    [8] = {"set:Pretty01 image:Normal_8","set:Pretty01 image:Pushed_8","set:Pretty01 image:Hover_8"},
    [9] = {"set:Pretty01 image:Normal_9","set:Pretty01 image:Pushed_9","set:Pretty01 image:Hover_9"},
    [10] = {"set:Pretty01 image:Normal_10","set:Pretty01 image:Pushed_10","set:Pretty01 image:Hover_10"},
	[11] = {"set:Pretty01 image:Normal_11","set:Pretty01 image:Pushed_11","set:Pretty01 image:Hover_11"},
}


function TargetEquip_PreLoad()

	-- Tá Khai m£t biên
	this:RegisterEvent("MAINTARGET_CHANGED");
	this:RegisterEvent("OTHERPLAYER_UPDATE_EQUIP");
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED");
	this:RegisterEvent("CLOSE_TARGET_EQUIP");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("OTHER_FIVEELEMENTS_UPDATE")
	this:RegisterEvent("UI_COMMAND")

	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")

end

function TargetEquip_OnLoad()
	-- K4 #25/#30: Game.exe 15p has no XunzhangSysScript (Thien Huan system): hide its button
	if XunzhangSysScript == nil then TargetEquip_Visual_Icon:Hide() end

	-- action buttion cái nút
	g_WEAPON			= TargetEquip_Equip11;		--??
	g_ARMOR			= TargetEquip_Equip12;		--??
	g_CAP					= TargetEquip_Equip1;			--??
	g_CUFF				= TargetEquip_Equip8;			--??
	g_BOOT				= TargetEquip_Equip4;			--?
	g_RING					= TargetEquip_Equip6;			--??
	g_SASH				= TargetEquip_Equip7;			--??
	g_NECKLACE		= TargetEquip_Equip13;		--??
	g_Dark					= TargetEquip_Equip14;		--??
	g_Charm				= TargetEquip_Equip9;			--??
	g_Charm2				= TargetEquip_Equip10;		--??2
	g_Shoulder			= TargetEquip_Equip3;			--??
	g_Glove				= TargetEquip_Equip2;			--??
	g_Ring2				= TargetEquip_Equip5;			--??2
	g_LongWen			= TargetEquip_Equip25;		--??
	g_RL						= TargetEquip_Equip16;		--??
	g_ZM						= TargetEquip_ZongMenSkill_TalentEquip;		--??

	m_ZhiZunAnimate[1]	= TargetEquip_Equip1_Animate					--??
	m_ZhiZunAnimate[2]	= TargetEquip_Equip12_Animate				--??
	m_ZhiZunAnimate[3]	= TargetEquip_Equip2_Animate					--??
	m_ZhiZunAnimate[4]	= TargetEquip_Equip4_Animate					--?
	m_ZhiZunAnimate[5]	= TargetEquip_Equip7_Animate					--??
	m_ZhiZunAnimate[6]	= TargetEquip_Equip6_Animate					--??
	m_ZhiZunAnimate[7]	= TargetEquip_Equip13_Animate				--??
	m_ZhiZunAnimate[11]	= TargetEquip_Equip5_Animate				--??2
	m_ZhiZunAnimate[12]	= TargetEquip_Equip9_Animate				--??
	m_ZhiZunAnimate[13]	= TargetEquip_Equip10_Animate			--??2
	m_ZhiZunAnimate[14]	= TargetEquip_Equip8_Animate				--??			
	m_ZhiZunAnimate[15]	= TargetEquip_Equip3_Animate				--??
	
    --- bäo thÕch trang b¸ v¸
    g_TargetEquip_Gem_Check_Buttons_red[1]  = TargetEquip_BaoShiCheckRed11
    g_TargetEquip_Gem_Check_Buttons_red[2]  = TargetEquip_BaoShiCheckRed3
    g_TargetEquip_Gem_Check_Buttons_red[3]  = TargetEquip_BaoShiCheckRed7
    g_TargetEquip_Gem_Check_Buttons_red[4]  = TargetEquip_BaoShiCheckRed8
    g_TargetEquip_Gem_Check_Buttons_red[5]  = TargetEquip_BaoShiCheckRed9
    g_TargetEquip_Gem_Check_Buttons_red[6]  = TargetEquip_BaoShiCheckRed10
    g_TargetEquip_Gem_Check_Buttons_red[7]  = TargetEquip_BaoShiCheckRed12
    g_TargetEquip_Gem_Check_Buttons_red[8]  = TargetEquip_BaoShiCheckRed1
    g_TargetEquip_Gem_Check_Buttons_red[9]  = TargetEquip_BaoShiCheckRed2
    g_TargetEquip_Gem_Check_Buttons_red[10] = TargetEquip_BaoShiCheckRed4
    g_TargetEquip_Gem_Check_Buttons_red[11] = TargetEquip_BaoShiCheckRed5
    g_TargetEquip_Gem_Check_Buttons_red[12] = TargetEquip_BaoShiCheckRed6
    g_TargetEquip_Gem_Check_Buttons_red[13] = TargetEquip_BaoShiCheckRed13
    g_TargetEquip_Gem_Check_Buttons_red[14] = TargetEquip_BaoShiCheckRed14
    g_TargetEquip_Gem_Check_Buttons_red[15] = TargetEquip_BaoShiCheckRed15
	g_TargetEquip_Gem_Check_Buttons_red[16] = TargetEquip_BaoShiCheckRed16

    g_TargetEquip_Gem_Check_Buttons_green[1]  = TargetEquip_BaoShiCheckGreen11
    g_TargetEquip_Gem_Check_Buttons_green[2]  = TargetEquip_BaoShiCheckGreen3
    g_TargetEquip_Gem_Check_Buttons_green[3]  = TargetEquip_BaoShiCheckGreen7
    g_TargetEquip_Gem_Check_Buttons_green[4]  = TargetEquip_BaoShiCheckGreen8
    g_TargetEquip_Gem_Check_Buttons_green[5]  = TargetEquip_BaoShiCheckGreen9
    g_TargetEquip_Gem_Check_Buttons_green[6]  = TargetEquip_BaoShiCheckGreen10
    g_TargetEquip_Gem_Check_Buttons_green[7]  = TargetEquip_BaoShiCheckGreen12
    g_TargetEquip_Gem_Check_Buttons_green[8]  = TargetEquip_BaoShiCheckGreen1
    g_TargetEquip_Gem_Check_Buttons_green[9]  = TargetEquip_BaoShiCheckGreen2
    g_TargetEquip_Gem_Check_Buttons_green[10] = TargetEquip_BaoShiCheckGreen4
    g_TargetEquip_Gem_Check_Buttons_green[11] = TargetEquip_BaoShiCheckGreen5
    g_TargetEquip_Gem_Check_Buttons_green[12] = TargetEquip_BaoShiCheckGreen6
    g_TargetEquip_Gem_Check_Buttons_green[13] = TargetEquip_BaoShiCheckGreen13
    g_TargetEquip_Gem_Check_Buttons_green[14] = TargetEquip_BaoShiCheckGreen14
    g_TargetEquip_Gem_Check_Buttons_green[15] = TargetEquip_BaoShiCheckGreen15
	g_TargetEquip_Gem_Check_Buttons_green[16] = TargetEquip_BaoShiCheckGreen16

    g_TargetEquip_Gem_Check_Buttons_BK[1]  = TargetEquip_BaoShiCheckBK1
    g_TargetEquip_Gem_Check_Buttons_BK[2]  = TargetEquip_BaoShiCheckBK2
    g_TargetEquip_Gem_Check_Buttons_BK[3]  = TargetEquip_BaoShiCheckBK3
    g_TargetEquip_Gem_Check_Buttons_BK[4]  = TargetEquip_BaoShiCheckBK4
    g_TargetEquip_Gem_Check_Buttons_BK[5]  = TargetEquip_BaoShiCheckBK5
    g_TargetEquip_Gem_Check_Buttons_BK[6]  = TargetEquip_BaoShiCheckBK6
    g_TargetEquip_Gem_Check_Buttons_BK[7]  = TargetEquip_BaoShiCheckBK7
    g_TargetEquip_Gem_Check_Buttons_BK[8]  = TargetEquip_BaoShiCheckBK8
    g_TargetEquip_Gem_Check_Buttons_BK[9]  = TargetEquip_BaoShiCheckBK9
    g_TargetEquip_Gem_Check_Buttons_BK[10] = TargetEquip_BaoShiCheckBK10
    g_TargetEquip_Gem_Check_Buttons_BK[11] = TargetEquip_BaoShiCheckBK11
    g_TargetEquip_Gem_Check_Buttons_BK[12] = TargetEquip_BaoShiCheckBK12
    g_TargetEquip_Gem_Check_Buttons_BK[13] = TargetEquip_BaoShiCheckBK13
    g_TargetEquip_Gem_Check_Buttons_BK[14] = TargetEquip_BaoShiCheckBK14
    g_TargetEquip_Gem_Check_Buttons_BK[15] = TargetEquip_BaoShiCheckBK15
	g_TargetEquip_Gem_Check_Buttons_BK[16] = TargetEquip_BaoShiCheckBK16

    TargetEquip_tips1 : Hide()
    TargetEquip_tips2 : Hide()
    TargetEquip_tips3 : Hide()
    TargetEquip_tips4 : Hide()
    TargetEquip_tips5 : Hide()
    TargetEquip_tips6 : Hide()
    TargetEquip_tips7 : Hide()
    TargetEquip_tips8 : Hide()
    TargetEquip_tips9 : Hide()
    TargetEquip_tips10 : Hide()
    TargetEquip_tips11 : Hide()
    TargetEquip_tips12 : Hide()
    TargetEquip_tips13 : Hide()
    TargetEquip_tips14 : Hide()
    TargetEquip_tips15 : Hide()
	TargetEquip_tips16 : Hide()

	g_TargetEquip_Frame_UnifiedPosition=TargetEquip_Frame:GetProperty("UnifiedPosition");
	
	TargetEquip_FightScore_Button:SetToolTip("#{PFBJ_160106_1}")
	

end
function TargetEquip_SetTabColor(idx)

end

-- OnEvent
function TargetEquip_OnEvent(event)

	if ( event == "MAINTARGET_CHANGED" and tonumber(arg0) == -1) then
		
		return;
	end
	if (event=="UI_COMMAND") and (tonumber(arg0) == 201810071) then
		SystemSetup:OpenEquipFrame( "other" );
		return
	end
	if( "HIDE_ON_SCENE_TRANSED" == event) then
		this : Hide();
		return;
	end
	if ("OTHERPLAYER_UPDATE_EQUIP" == event) then 
		if (not CachedTarget:IsPresent(1)) then
			return;
		end
		
		if g_PlayerID ~= GetTargetMenuGUID() then
		    g_PlayerID = GetTargetMenuGUID();
		end

		g_objCared = CachedTarget:GetData("NPCID", 1)
		if (type(g_objCared) ~="number") then
			PushDebugMessage ("#{JSCK_90507_1}")				-- ???????????????
			return
		end

		local otherUnionPos = Variable:GetVariable("OtherUnionPos");
		if(otherUnionPos ~= nil) then
			TargetEquip_Frame:SetProperty("UnifiedPosition", otherUnionPos);
		end
		TargetEquip_SetTabColor(0);
		TargetEquip_SelfEquip:SetCheck(1);
		TargetEquip_TargetData:SetCheck(0);

		TargetEquip_FakeObject:SetFakeObject("");
		CachedTarget:TargetEquip_ChangeModel();
		TargetEquip_FakeObject:SetFakeObject("Target");

		-- b¡t ð¥u quan tâm OBJ
		TargetEquip_BeginCareObject(g_objCared);
		TargetEquip_OnUpdateShow();
		TargetEquip_RefreshEquip();

		this:Show();
		return;
	end

	if( "CLOSE_TARGET_EQUIP" == event ) then

		TargetEquip_CloseUI();
		return;
	elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= g_objCared) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if( arg1=="destroy") then
			TargetEquip_CloseUI();
			return;
		end

	elseif (event == "ADJEST_UI_POS" ) then
		TargetEquip_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		TargetEquip_Frame_On_ResetPos()
	elseif event == "OTHER_FIVEELEMENTS_UPDATE"  and this:IsVisible() then
		TargetEquip_UpdateFiveElementsTip()
		return
	end

end

function AppTgrearanceLevel()
	local cur =  DataPool:GetTgrZDPingFeng(1)
	local nAppearPoint ={
	{1,350000,"Thanh nhã"},	
	{2,450000,"Tu¤n d§t"},	
	{3,650000,"Lâm Phong"},	
	{4,800000,"Lßu vân"},	
	{5,950000,"Kh·i hà"},	
	{6,1100000,"Tinh màu"},	
	{7,1300000,"Ánh trång"},	
	{8,1500000,"Kinh h°ng"},	
	{9,8800000,"Tuy®t ðÕi"},	
	}
	local tablecur = {}
	for i = 1,9 do
		if cur < nAppearPoint[i][2] then
			tablecur = {cur_level=nAppearPoint[i][1],name=nAppearPoint[i][3],nextlvName=nAppearPoint[i+1][3],max_value=nAppearPoint[i][2]}
			break
		end
	end
	return tablecur.cur_level
end

-- ð±i m¾i di­n viên c½ bän tin tÑc
function TargetEquip_OnUpdateShow()

	local nNumber = 0;
	local nMaxnumber = 0;
	local strName = "";

	-- nh§n ðßþc tên
	strName = CachedTarget:GetData("NAME", 1);
	g_Cur_Name = strName;
	TargetEquip_PageHeader:SetText("#gFF0FA0" .. strName );

	g_TargetEquip_Cur_ZoneWorldId = CachedTarget:GetData("ZONEWORLDID", 1);

	-- nh§n ðßþc danh hi®u
	strName = CachedTarget:GetData("TITLE", 1)
	TargetEquip_Agname:SetText( ""..strName );

	-- nh§n ðßþc bang phái
	strName = CachedTarget:GetData("GUILD", 1)
	TargetEquip_Confraternity:SetText( ""..strName );
	
	-- nh§n ðßþc c¤p b§c
	nNumber = CachedTarget:GetData("LEVEL", 1);
	TargetEquip_Level:SetText("C¤p b§c: " .. tostring( nNumber ));

	-- nh§n ðßþc ph¯i ngçu tin tÑc
	local szConsort = SystemSetup:GetPrivateInfo("other","Consort");
	TargetEquip_Spouse:SetText(szConsort);

	-- local tarWGLevel = AppTgrearanceLevel()
	-- if tarWGLevel >= 1 and tarWGLevel <= table.getn(g_TargetEquip_PrettyImage) then
		-- TargetEquip_Pretty:SetProperty("Image", g_TargetEquip_PrettyImage[tarWGLevel][1])
	-- end

	--nh§n ðßþc chiªn ð¤u cho ði¬m
	--nh§n ðßþc chiªn ð¤u cho ði¬m
	nNumber = DataPool:GetTgrZDPingFeng(0)
	TargetEquip_FightScore:SetText("#{ZDPF_130115_01}"..tostring(nNumber));
	local equipScoreHH = DataPool:GetTgrZDPingFeng(1)
	TargetEquip_FightScore:SetToolTip(ScriptGlobal_Format("#{ZDPF_130115_02}",equipScoreHH))
	
	-- môn phái
	local menpai = CachedTarget:GetData("MEMPAI",1);
	local strMenpai = "";

	-- nh§n ðßþc môn phái tên.
	if(0 == menpai) then
		strMenpai = "Thiªu Lâm";

	elseif(1 == menpai) then
		strMenpai = "Minh Giáo";

	elseif(2 == menpai) then
		strMenpai = "Cái Bang";

	elseif(3 == menpai) then
		strMenpai = "Võ Ðang";

	elseif(4 == menpai) then
		strMenpai = "Nga Mi";

	elseif(5 == menpai) then
		strMenpai = "Tinh Túc";

	elseif(6 == menpai) then
		strMenpai = "Thiên Long";

	elseif(7 == menpai) then
		strMenpai = "Thiên S½n";

	elseif(8 == menpai) then
		strMenpai = "Tiêu Dao";

	elseif(9 == menpai) then
		strMenpai = "Tñ do";

	elseif(10== menpai) then
		strMenpai = "Mµ Dung";

	elseif(11== menpai) then
		strMenpai = "Ðß¶ng Môn";
		
	elseif(12== menpai) then
		strMenpai = "QuÖ C¯c";
		
	elseif(13== menpai) then
		strMenpai = "#{XQ_MP_15}";--???
	
	elseif(14== menpai) then
		strMenpai = "#{XMPHM_210604_01}";
		
	elseif(15== menpai) then--menpai15 mptodo
		strMenpai = "#{GMGameInterface_Script_DataPool_Info_ERenGu}";	
	end

	-- thiªt trí bi¬u hi®n môn phái.
	TargetEquip_MenPai:SetText("Phái: " .. strMenpai);

	-- cá nhân thuyªt minh
	local szLuck = SystemSetup:GetPrivateInfo("other","luck");
	TargetEquip_Message:SetText("");

    -- bi¬u hi®n phøc vø khí danh
    TargetEquip_SetFuwuqi( )
	
	
	local levelIndex = 6
		
	-- if levelIndex >= 0 and levelIndex < 7 then
	
		-- local nCurDuanWei1 = 6
		-- local nCurDuanWei2 = 5
		-- local nCurDuanWei3 = 3
		
		-- local szNormalImage = g_TargetEquip_BW_Image[levelIndex][nCurDuanWei1].NormalImage
		-- local szHoverImage = g_TargetEquip_BW_Image[levelIndex][nCurDuanWei1].HoverImage
		-- local szPushedImage = g_TargetEquip_BW_Image[levelIndex][nCurDuanWei1].PushedImage
		
		-- local dw1Name = g_TargetEquip_BW_Dw1_Name[nCurDuanWei1]
		-- local dw2Name = g_TargetEquip_BW_Dw2_Name[nCurDuanWei2]
		-- local dw2NameYellow = g_TargetEquip_BW_Dw2_NameYellow[nCurDuanWei2]
		
		-- if nCurDuanWei1 >= 6 then
			-- TargetEquip_BW_Match1:Show()
			-- TargetEquip_BW_Match:Hide()
			-- TargetEquip_BW_Match1_Button:SetProperty("NormalImage", szNormalImage)
			-- TargetEquip_BW_Match1_Button:SetProperty("HoverImage", szHoverImage)
			-- TargetEquip_BW_Match1_Button:SetProperty("PushedImage", szPushedImage)
			-- local tips = ScriptGlobal_Format("#{BWDH_180804_185}", g_TargetEquip_BW_Level[levelIndex].name, dw1Name..nCurDuanWei3.."#{BWPH_180815_27}")
			-- TargetEquip_BW_Match1_Button:SetToolTip(tips)
			-- TargetEquip_BW_Match1_Text:SetText(nCurDuanWei3)
		-- else
			-- TargetEquip_BW_Match1:Hide()
			-- TargetEquip_BW_Match:Show()
			-- TargetEquip_BW_Match_Button:SetProperty("NormalImage", szNormalImage)
			-- TargetEquip_BW_Match_Button:SetProperty("HoverImage", szHoverImage)
			-- TargetEquip_BW_Match_Button:SetProperty("PushedImage", szPushedImage)
			-- local tips = ScriptGlobal_Format("#{BWDH_180804_185}", g_TargetEquip_BW_Level[levelIndex].name, dw1Name..dw2Name.."#{BWDH_180804_142}")
			-- TargetEquip_BW_Match_Button:SetToolTip(tips)
			-- TargetEquip_BW_Match_Text:SetText(dw2NameYellow.."#{BWDH_180804_176}")
		-- end
	-- else
		-- TargetEquip_BW_Match:Hide()
		-- TargetEquip_BW_Match1:Hide()
	-- end
end


-- näy sinh cái m¾i trang b¸
function TargetEquip_RefreshEquip()

	--  thanh Không cái nút bi¬u hi®n ð° tiêu
	g_WEAPON:SetActionItem(-1);			--??
	g_CAP:SetActionItem(-1);				--??
	g_ARMOR:SetActionItem(-1);			--??
	g_CUFF:SetActionItem(-1);				--??
	g_BOOT:SetActionItem(-1);				--?
	g_SASH:SetActionItem(-1);				--??
	g_RING:SetActionItem(-1);				--??
	g_NECKLACE:SetActionItem(-1);		--??
	g_Dark:SetActionItem(-1);				--??
	g_Charm:SetActionItem(-1);			-- ??
	g_Charm2:SetActionItem(-1);			-- ??2
	g_Shoulder:SetActionItem(-1);		-- ??
	g_Glove:SetActionItem(-1);			-- ??
	g_Ring2:SetActionItem(-1);			-- ??2
	g_LongWen:SetActionItem(-1);		-- ?? g_RL
	g_RL:SetActionItem(-1);			--????
	g_ZM:SetActionItem(-1);			--????
	
	local ActionWeapon 		= EnumAction(0, "targetequip");
	local ActionCap    		= EnumAction(1, "targetequip");
	local ActionArmor  		= EnumAction(2, "targetequip");
	local ActionGlove		= EnumAction(3, "targetequip");
	local ActionBoot   		= EnumAction(4, "targetequip");
	local ActionSash   		= EnumAction(5, "targetequip");
	local ActionRing    	= EnumAction(6, "targetequip");
	local ActionNecklace	= EnumAction(7, "targetequip");
	local ActionDark		= EnumAction(17, "targetequip");    --?????  by houzhifang
	local ActionRing2		= EnumAction(11, "targetequip");
	local ActionCharm		= EnumAction(12, "targetequip");
	local ActionCharm2		= EnumAction(13, "targetequip");
	local ActionCuff  		= EnumAction(14, "targetequip");
	local ActionShoulder	= EnumAction(15, "targetequip");
	local ActionLongWen		= EnumAction(9, "targetequip");
	local ActionRL			= EnumAction(10, "targetequip");
	local ActionZongMenEquip= DataPool:UnEnumActionEx(1, "targetequip");
	
	
	-- bi¬u hi®n nhân thân thßþng vû khí trang b¸
	g_WEAPON:SetActionItem(ActionWeapon:GetID());			--??
	g_CAP:SetActionItem(ActionCap:GetID());						--??
	g_ARMOR:SetActionItem(ActionArmor:GetID());				--??
	g_CUFF:SetActionItem(ActionCuff:GetID());					--??
	g_BOOT:SetActionItem(ActionBoot:GetID());					--?
	g_SASH:SetActionItem(ActionSash:GetID());					--??
	g_RING:SetActionItem(ActionRing:GetID());					--??
	g_NECKLACE:SetActionItem(ActionNecklace:GetID());	--??
	g_Dark:SetActionItem(ActionDark:GetID());					--??
	g_Charm:SetActionItem(ActionCharm:GetID());				-- ??
	g_Charm2:SetActionItem(ActionCharm2:GetID());			-- ??2
	g_Shoulder:SetActionItem(ActionShoulder:GetID());	-- ??
	g_Glove:SetActionItem(ActionGlove:GetID());				-- ??
	g_Ring2:SetActionItem(ActionRing2:GetID());				-- ??2
	g_LongWen:SetActionItem(ActionLongWen:GetID());-- ??
	g_RL:SetActionItem(ActionRL:GetID());	--????
	g_ZM:SetActionItem(ActionZongMenEquip:GetID());	--????
	TargetEquip_UpdateZhiZunAnimate()
	
    --- bi¬u hi®n nhân thân thßþng bäo thÕch trang b¸ v¸
	TargetEquip_UpdateGemContainer( )

	local att,def = DataPool:GetTargetChuanCi()
	if att ~= nil and def ~= nil then
		local nMinAttackLevel = DataPool:Lua_GetTargetEnchanceMinLevel(0)
		local nMinDefenceLevel = DataPool:Lua_GetTargetEnchanceMinLevel(1)
		
		local nAttackValue = DataPool:Lua_GetEnchanceSetInfo( 0 , 3, nMinAttackLevel )
		local nDefenceValue = DataPool:Lua_GetEnchanceSetInfo( 1 , 3, nMinDefenceLevel )
		
		local nAttackValueAdd = math.ceil( ( att * nAttackValue ) / 100  )
		local nDefenceValueAdd = math.ceil(( def * nDefenceValue ) /  100 )
		
		local strAttackTip = ScriptGlobal_Format("#{ZBQH_130521_28}" ,tostring(att) , tostring(nAttackValueAdd))
		local strDefenceTip = ScriptGlobal_Format("#{ZBQH_130521_30}" ,tostring(def) , tostring(nDefenceValueAdd))
		
		TargetEquip_HurtFastness:SetToolTip(strAttackTip.."#r#{ZBQH_130521_29}" );
		TargetEquip_DefenceFastness:SetToolTip(strDefenceTip.."#r#{ZBQH_130521_31}" );
	end	
	--Th¥n Mµc Vß½ng Ðïnh
	--th¬ lñc
	local nConValue = DataPool:GetTargetShenDing("LIANDANLUCONVALUE")+DataPool:GetTargetShenDing("RongHeConValue")
	local strConText = "#{XLDL_140606_02}";
	if nConValue ~= nil and type(nConValue) == "number" and nConValue > 0 then
		strConText = strConText.."#rth¬ lñc: +"..tostring(nConValue)
	end
	--thuµc tính công
	local nIce, nFire, nThunder, nPoison = DataPool:GetTargetShenDing("Attack_IFTPValue")
	if nIce ~= nil and nIce > 0 then
		strConText = strConText.."#rBång Công: +"..tostring(nIce);
	end
	if nFire ~= nil and nFire > 0 then
		strConText = strConText.."#rHöa Công: +"..tostring(nFire);
	end
	if nThunder ~= nil and nThunder > 0 then
		strConText = strConText.."#rHuy«n Công: +"..tostring(nThunder);
	end
	if nPoison ~= nil and nPoison > 0 then
		strConText = strConText.."#rÐµc Công ðánh: +"..tostring(nPoison);
	end
	
	TargetEquip_ShenDing_Icon:SetToolTip(strConText);
	
	local nMinAttactLevel = DataPool:Lua_GetTargetEnchanceMinLevel(0)
	local nMinDefenceLevel = DataPool:Lua_GetTargetEnchanceMinLevel(1)
	local nSumLevel = 6 * (nMinAttactLevel + nMinDefenceLevel)
	
	if nSumLevel < m_EnchanceLevel[1] then
		TargetEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua1" )
	elseif nSumLevel < m_EnchanceLevel[2] then
		TargetEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua2" )
	elseif nSumLevel < m_EnchanceLevel[3] then
		TargetEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua3" )
	elseif nSumLevel < m_EnchanceLevel[4] then
		TargetEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua4" )
	else
		TargetEquip_Effect:SetProperty("Image" , "set:UIIcons1 image:Equip_qianghua5" )
	end
	
	TargetEquip_UpdateFiveElementsTip()

end


function TargetEquip_UpdateZhiZunAnimate()
	for i = 1 , 15 do
		
		if i ~= 8 and i ~= 9 and i ~= 10 then			--8:?? 9:?? 10:??
			m_ZhiZunAnimate[ i ]:Hide()
			local ActionEquip = EnumAction(i, "targetequip")
			if ActionEquip ~= nil and ActionEquip:GetDefineID() ~= -1 then
				if DataPool:GetTargetEquipZhiZunType(i) == 1 then	
					m_ZhiZunAnimate[ i ]:Show()
					m_ZhiZunAnimate[ i ]:SetProperty("Animate" , "ZhiZun_Flash_Big")
				elseif DataPool:GetTargetEquipZhiZunType(i) == 2 then
					m_ZhiZunAnimate[ i ]:Show()
					m_ZhiZunAnimate[ i ]:SetProperty("Animate" , "JunXian_Flash3")
				elseif DataPool:GetTargetEquipZhiZunType(i) == -1 then
					m_ZhiZunAnimate[ i ]:Hide()
				else
					m_ZhiZunAnimate[ i ]:Hide()
				end
			end
		end
	end
end 
----------------------------------------------------------------------------------
--
-- xoay tròn ngß¶i ch½i mô hình (hß¾ng tä)
--
function TargetEquip_Modle_TurnLeft(start)
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		TargetEquip_FakeObject:RotateBegin(-0.3);
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
	else
		TargetEquip_FakeObject:RotateEnd();
	end
end

----------------------------------------------------------------------------------
--
-- xoay tròn ngß¶i ch½i mô hình (hß¾ng hæu)
--
function TargetEquip_Modle_TurnRight(start)
	--hß¾ng hæu xoay tròn b¡t ð¥u
	if(start == 1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		TargetEquip_FakeObject:RotateBegin(0.3);
	--hß¾ng hæu xoay tròn kªt thúc
	else
		TargetEquip_FakeObject:RotateEnd();
	end
end

----------------------------------------------------------------------------------------
--
-- ðóng cØa m£t biên
--
function TargetEquip_CloseUI()

	this:Hide();

	-- hüy bö quan tâm OBJ
	TargetEquip_StopCareObject(g_objCared);

	-- thanh Không FakeModelcØa s±
	TargetEquip_FakeObject:SetFakeObject("");
--	CachedTarget:TargetEquip_DestroyUIModel();

	-- thanh Không vai di­n tin tÑc cùng trang b¸ ð° tiêu
	TargetEquip_ClearPlayerInfo();
	TargetEquip_ClearEquipItem();

    --- ðóng cØa mµt ki®n ð±i bäo thÕch xem xét m£t biên
    --- n½i này phøc dùng hÕ phía dß¾i này Event, 3  tö vë ðóng cØa TargetEquipBaoshiCheckm£t biên
    PushEvent( "GEM_CONTAINER_CHECK", 1, 3 )
end

----------------------------------------------------------------------------------------
--
-- thanh Không trang b¸ m£t biên trung vai di­n tin tÑc
--
function TargetEquip_ClearPlayerInfo()

	TargetEquip_PageHeader:SetText("");
	TargetEquip_Agname:SetText("");
	TargetEquip_Confraternity:SetText("");
	TargetEquip_Level:SetText("C¤p: ");
	TargetEquip_Spouse:SetText("");
	TargetEquip_MenPai:SetText("Phái: ");
	TargetEquip_Message:SetText("");
    TargetEquip_Fuwuqi:SetText("")
end

----------------------------------------------------------------------------------------
--
--  thanh Không trang b¸ m£t biên trung trang b¸ ð° tiêu
--
function TargetEquip_ClearEquipItem()

	--  thanh Không cái nút bi¬u hi®n ð° tiêu
	g_WEAPON:SetActionItem(-1);			--??
	g_CAP:SetActionItem(-1);				--??
	g_ARMOR:SetActionItem(-1);			--??
	g_CUFF:SetActionItem(-1);				--??
	g_BOOT:SetActionItem(-1);				--?
	g_SASH:SetActionItem(-1);				--??
	g_RING:SetActionItem(-1);				--??
	g_NECKLACE:SetActionItem(-1);		--??
	g_Dark:SetActionItem(-1);			--??
	g_Charm:SetActionItem(-1);		-- ??
	g_Charm2:SetActionItem(-1);		-- ??2
	g_Shoulder:SetActionItem(-1);		-- ??
	g_Glove:SetActionItem(-1);		-- ??
	g_Ring2:SetActionItem(-1);		-- ??2
	g_LongWen:SetActionItem(-1);		-- ??
	g_RL:SetActionItem(-1);   --????
end
----------------------------------------------------------------------------------------
--
--'tß tán gçu'cái nút hß·ng Ñng hàm s¯
--
function Set_To_Private()

	CachedTarget:Set_To_Private(g_Cur_Name);

end

----------------------------------------------------------------------------------------
--
--'thêm cho thöa ðáng hæu'cái nút hß·ng Ñng hàm s¯
--
function Set_To_Friend()
	DataPool:AddFriend( Friend:GetCurrentTeam(),g_Cur_Name );
end

function GetTargetID()
    return g_PlayerID
end

--=========================================================
--b¡t ð¥u quan tâm OBJ
--· b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'OBJ,
--nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function TargetEquip_BeginCareObject(objCaredId)

	if (type(objCaredId) == "number") then
		g_objCared = objCaredId;
		this:CareObject(g_objCared, 1, "TargetEquip");
	else
		return;
	end

end

--=========================================================
--ðình chï v¾i m² OBJquan tâm
--=========================================================
function TargetEquip_StopCareObject(objCaredId)

	if (objCaredId ~= nil and type(objCaredId) ~= nil and type(objCaredId) == "number") then
		this:CareObject(objCaredId, 0, "TargetEquip");
		g_objCared = -1;
	else
		return;
	end

end

function TargetEquip_Frame_On_ResetPos()
	TargetEquip_Frame:SetProperty("UnifiedPosition", g_TargetEquip_Frame_UnifiedPosition);
end


function TargetEquip_SetFuwuqi( )
	TargetEquip_Fuwuqi:SetText( "" )
end

local g_TargetEuip_TypeList =
{
	[1]  = { name="#{WBSS_120727_34}", gemConIndex=0,  equipIndex=0,  },    --- ??
	[2]  = { name="#{WBSS_120727_26}", gemConIndex=11, equipIndex=14, },    --- ??
	[3]  = { name="#{WBSS_120727_30}", gemConIndex=6,  equipIndex=6,  },    --- ?????
	[4]  = { name="#{WBSS_120727_31}", gemConIndex=8,  equipIndex=11, },    --- ?????
	[5]  = { name="#{WBSS_120727_32}", gemConIndex=9,  equipIndex=12, },    --- ?????
	[6]  = { name="#{WBSS_120727_33}", gemConIndex=10, equipIndex=13, },    --- ?????
	[7]  = { name="#{WBSS_120727_35}", gemConIndex=2,  equipIndex=16,  },    --- ??
	[8]  = { name="#{WBSS_120727_24}", gemConIndex=1,  equipIndex=1,  },    --- ??
	[9]  = { name="#{WBSS_120727_25}", gemConIndex=12, equipIndex=15, },    --- ??
	[10] = { name="#{WBSS_120727_27}", gemConIndex=3,  equipIndex=3,  },    --- ??
	[11] = { name="#{WBSS_120727_28}", gemConIndex=5,  equipIndex=5,  },    --- ??
	[12] = { name="#{WBSS_120727_29}", gemConIndex=4,  equipIndex=4,  },    --- ??
	[13] = { name="#{WBSS_120727_36}", gemConIndex=7,  equipIndex=7,  },    --- ??
	[14] = { name="#{WBSS_120727_37}", gemConIndex=13, equipIndex=17, },    --- ??
	[15] = { name="#{WBSS_120727_39}", gemConIndex=15, equipIndex=18, },    --- ??
	[16] = { name="#{WBSS_120727_38}", gemConIndex=14, equipIndex=10, },    --- ??
	[17] = { name="#{BHZB_140521_241}", gemConIndex=16, equipIndex=9, },    --- ????
}

--- bi¬u hi®n nhân thân thßþng bäo thÕch trang b¸ v¸
function TargetEquip_UpdateGemContainer( )
    -- local ret = 0
    for i = 1, g_TargetEquip_Gem_Contain_Num do
        -- g_TargetEquip_Gem_Check_Buttons_BK[i]    : Hide()
        -- ret = TargetEquip_Can_SwitchGem( i )
        -- if ret == 1 then
            -- bình thß¶ng thái: Ngß¶i ch½i h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i, trang b¸ v¸ thßþng t°n tÕi trang b¸ thä t¤t cä trang b¸ v¸ thßþng bäo thÕch ð«u có th¬ tiªn hành trao ð±i khi
            -- g_TargetEquip_Gem_Check_Buttons_green[i] : Enable()
            -- g_TargetEquip_Gem_Check_Buttons_green[i] : Show()
            -- g_TargetEquip_Gem_Check_Buttons_green[i] : SetToolTip( "#{WBSS_120727_44}" )
            -- g_TargetEquip_Gem_Check_Buttons_red[i]   : Hide()
        -- else
            --- d¸ thß¶ng thái: Ngß¶i ch½i h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i, trang b¸ v¸ thßþng không t°n tÕi trang b¸ ho£c phi t¤t cä trang b¸ v¸ thßþng bäo thÕch ð«u có th¬ tiªn hành trao ð±i khi
            g_TargetEquip_Gem_Check_Buttons_red[i]   : Hide()   -- Kham Van Bao da bo (29/10/2026)
            g_TargetEquip_Gem_Check_Buttons_green[i] : Hide()
        end
    -- end

end

function TargetEquip_Can_SwitchGem( curSel )
	if curSel == 16 then
		curSel = 17
	end
    local equipPoint = g_TargetEuip_TypeList[curSel].equipIndex
    local gemConPos  = g_TargetEuip_TypeList[curSel].gemConIndex

    --- nh§n ðßþc trang b¸ thßþng bäo thÕch
    local equipIndex, equipGem1, equipGem2, equipGem3, equipGem4 = Lua_SplitWearedEquipGem_Other( equipPoint )
    local equipTypeList = {}
    local gemIndexList  = {}
    gemIndexList[1] = equipGem1
    gemIndexList[2] = equipGem2
    gemIndexList[3] = equipGem3
    gemIndexList[4] = equipGem4
    if equipIndex ~= -1 then
        for i = 1, 4 do
            if gemIndexList[i] > 0 then
                equipTypeList[i] = TargetEquip_GetGemTypeByIndex( gemIndexList[i] )
            else
                equipTypeList[i] = -1
            end
        end
    else
        --- không có trang b¸
        return 0
    end

    --- tiªp theo nh§n ðßþc trang b¸ v¸ thßþng bäo thÕch loÕi hình
    local gemConTypeList  = { }
    local bHaveGemCon     = 0       --- ?????????
    local conGem1, conGem2, conGem3, conGem4 = Lua_Get_OtherPlayerEquip_GemContainerInfo( gemConPos )
    gemConTypeList[1] = conGem1
    gemConTypeList[2] = conGem2
    gemConTypeList[3] = conGem3
    gemConTypeList[4] = conGem4
    for i = 1, 4 do
        if gemConTypeList[i] > 0 then
            gemConTypeList[i] = TargetEquip_GetGemTypeByIndex( gemConTypeList[i] )
            bHaveGemCon       = 1
        else
            gemConTypeList[i] = -1
        end
    end

    if bHaveGemCon == 0 then
        return 0
    end

    --- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
    for i = 1, 4 do
        --- nªu trang b¸ v¸ thßþng có bäo thÕch
        if gemConTypeList[i] > 0 then
            -- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
            if equipTypeList[i] <= 0 then
                return 0
            end
            equipTypeList[i] = gemConTypeList[i]
        end
    end

    --- phán ðoán trao ð±i sau, trß¾c m£t trang b¸ ti«n ba kh±ng hay không s¨ xu¤t hi®n ð°ng loÕi hình bäo thÕch
--    if equipTypeList[1] > 0 then
--        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[1] == equipTypeList[3] ) then
--            return 0
--        end
--    end
--
--    if equipTypeList[2] > 0 then
--        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[2] == equipTypeList[3] ) then
--            return 0
--        end
--    end
--
--    if equipTypeList[3] > 0 then
--        if ( equipTypeList[1] == equipTypeList[3] ) or ( equipTypeList[2] == equipTypeList[3] ) then
--            return 0
--        end
--    end

    return 1
end

--- cån cÑ v§t ph¦m danh sách hào ðªn nh§n ðßþc v§t ph¦m loÕi hình
function TargetEquip_GetGemTypeByIndex( itemTblIdx )
    if itemTblIdx == nil or itemTblIdx <= 0 then
        return -1
    end

    local tmpValue = math.mod( itemTblIdx, 100000 )
    local itemType = math.floor( tmpValue / 1000 )
    return itemType
end

function TargetEquip_BaoShiCheck_Clicked( btnIndex )
    if btnIndex < 0 or btnIndex > 17 then
        return
    end
    PushEvent( "GEM_CONTAINER_CHECK", btnIndex, 1 )
end



function TargetEquip_EnchanceSetAttr_MouseEnter()
	local SetX= TargetEquip_Effect:GetProperty("AbsoluteXPosition") + TargetEquip_Bk1:GetProperty("AbsoluteXPosition")+TargetEquip_FakeObject_Frame:GetProperty("AbsoluteXPosition")+TargetEquip_Frame_Client:GetProperty("AbsoluteXPosition")+TargetEquip_Client:GetProperty("AbsoluteXPosition") +TargetEquip_Frame:GetProperty("AbsoluteXPosition") 
	local SetY = TargetEquip_Effect:GetProperty("AbsoluteYPosition")  + TargetEquip_Bk1:GetProperty("AbsoluteYPosition")+TargetEquip_FakeObject_Frame:GetProperty("AbsoluteYPosition")+TargetEquip_Frame_Client:GetProperty("AbsoluteYPosition")+TargetEquip_Client:GetProperty("AbsoluteYPosition")+TargetEquip_Frame:GetProperty("AbsoluteYPosition")
	local SetWidth = TargetEquip_Effect:GetProperty("AbsoluteWidth")
	local SetHeight = TargetEquip_Effect:GetProperty("AbsoluteHeight")
	PushEvent("UI_COMMAND",201901203, SetX,SetY,SetWidth,SetHeight)
end

function TargetEquip_EnchanceSetAttr_MouseLeave()
	PushEvent("UI_COMMAND",201901204)
end

function TargetEquip_ZhiZunEquipSet_MouseEnter()

end

function TargetEquip_ZhiZunEquipSet_MouseLeave()
end

function TargetEquip_ZhiZunEquipSet_MouseClick()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenOtherFiveElementsPage(GetTargetMenuGUID())
end



function TargetEquip_UpdateFiveElementsTip()
	local nLevel = CachedTarget:GetData("LEVEL", 1)
	if nLevel < 85 then
		TargetEquip_ZhiZun_Icon:SetToolTip("#{ZZZB_150811_115}")
		return
	end
	
	local strTips = {}
	
	for i = 1 , 5 do
		
		strTips[ i ] = ""
		
		local bElementsActive 	= DataPool:IsOtherFiveElements_ElementsActive( i - 1 )
		local bElementsLevel	= DataPool:GetOtherFiveElements_ElementsLevel( i - 1 )
		local bElementsType		= DataPool:GetOtherFiveElements_ElementsType( i - 1 )
			
		if bElementsLevel > 0 then

			if i == 3 or i == 5 then
				
				local nElementsValue = DataPool:Lua_GetOtherFiveElementsValueWithEquipAndJade( i - 1 )
				
				local nValueText = tostring(g_ElementsValueName[ i ][ 1 ]).." +"..tostring(nElementsValue)
				strTips[ i ] = strTips[ i ]..tostring(nValueText)
				
			end
			
			if i == 1 or i == 2 or i == 4 then
				if g_ElementsValueName[ i ][ bElementsType ] ~= nil then
					
					local nElementsValue = DataPool:Lua_GetOtherFiveElementsValueWithEquipAndJade( i - 1 )
					
					local nValueText = tostring(g_ElementsValueName[ i ][ bElementsType ]).." +"..tostring(nElementsValue)
					
					strTips[ i ] = strTips[ i ]..tostring(nValueText)
					
				end
			end
			
		else
			strTips[ i ] = strTips[ i ].."#{ZZZB_150811_117}"
		end
	end
	
	local stringToolTip = "#YLoan Kim Bäo Ng÷c: "..strTips[ 1 ].."#rVân Thüy Bäo Ng÷c: "..strTips[ 2 ].."#rKiªn Mµc Bäo Ng÷c: "..strTips[ 3 ].."#rThiên Höa Bäo Ng÷c: "..strTips[ 4 ].."#rTÑc Th± Bäo Ng÷c: "..strTips[ 5 ]	-- ui-fixes-20261121 r21: no nested #{..} in ScriptGlobal_Format
	
	TargetEquip_ZhiZun_Icon:SetToolTip(stringToolTip)
end

function TargetEquip_ShowFightScore()
	local nLevel = CachedTarget:GetData("LEVEL")
	if nLevel < 30 then
		PushDebugMessage("#{PFBJ_160106_2}")
	else
		PushEvent( "TARGETEQUIP_FIGHTSCORE_SHOW" )
	end
end

function TargetEquip_OpenShopDress()
	-- Clear_XSCRIPT();
		-- Set_XSCRIPT_Function_Name("TargetEquip_OpenShopDress");
		-- Set_XSCRIPT_ScriptID(900028);
		-- Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		-- Set_XSCRIPT_Parameter(1,g_objCared)
		-- Set_XSCRIPT_ParamCount(2)
	-- Send_XSCRIPT();
	-- TargetEquip_CloseUI()
end
function FightScoreLeveltarget()
	local cur = DataPool:GetXYJServerData(0)
	local nFightPoint ={
	{1,200000,"Thanh nhã"},	
	{2,400000,"Tu¤n d§t"},	
	{3,600000,"Lâm Phong"},	
	{4,800000,"Lßu vân"},	
	{5,1000000,"Kh·i hà"},	
	{6,1200000,"Tinh màu"},	
	{7,1400000,"Ánh trång"},	
	{8,1600000,"Kinh h°ng"},	
	{9,1800000,"Tuy®t ðÕi"},	
	{10,9999999,"LÕc th¥n"},		
	}
	local tablecur = {}
	for i = 1,10 do
		if cur < nFightPoint[i][2] then
			tablecur = {cur_level=nFightPoint[i][1],name=nFightPoint[i][3],nextlvName=nFightPoint[i+1][3],max_value=nFightPoint[i][2]}
			break
		end
	end
	return tablecur
end


-- Tá Khai ngß¶i ch½i tin tÑc m£t biên
function TargetEquip_TargetData_Down()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("other")
end
--trân thú
function TargetEquip_OtherPet_Down()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");
end
--ðÑa con
function TargetEquip_TargetInfant_Switch() 
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end 

--võ h°n
function TargetEquip_TargetWuhun_Switch()
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end
--bí t¸ch
function TargetEquip_TargetMiji_Down()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end
--chân nguyên
function TargetEquip_ZhenYuan_Down()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end
--kinh mÕch
function TargetEquip_OtherJingMai_Down()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2019012102)
	this:Hide()
end

--Th¥n Mµc Vß½ng Ðïnh
function TargetEquip_TargetShenDing_Down()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1);
	
	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
end
--hi®p ¤n
function TargetEquip_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end
--trong bäo kh¯ giám
function TargetEquip_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end
--võ ý
function TargetEquip_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

--th¥n khí
function TargetEquip_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end
function TargetEquip_ShowXingZhen()	
	PushEvent("UI_COMMAND",2022031301)
end
--tinh bàn   chú thích NJBZ_220816_11
function TargetEquip_OtherArmor_Down()
	Variable:SetVariable("OtherUnionPos", TargetEquip_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110901)
end
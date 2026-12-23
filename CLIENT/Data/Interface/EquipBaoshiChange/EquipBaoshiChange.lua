--- M£c trong bäo kh¯ ðßþc khäm
--- Author: David Gao 2012.08.13

local g_EquipBaoshiChange_SERVER_CONTROL_1 = 2012081307   --- ?????????
local g_EquipBaoshiChange_Frame_UnifiedPosition
local g_EquipBaoshiChange_ObjCared = -1

local g_EquipBaoshiChange_Container_Gems = {}    --- ???????
local g_EquipBaoshiChange_Container_Info = {}    --- ?????????
local g_EquipBaoshiChange_Container_Animates = {}    --- ???????

local g_EquipBaoshiChange_Equip_Gems     = {}    --- ??????
local g_EquipBaoshiChange_Equip_Info     = {}    --- ????????

local g_EquipBaoshiChange_NeedHint       = 0     --- ??????

local g_EquipBaoshiChange_YuanBaoPay = 1

-- t¤t cä th¥n khí ð«u có th¬ ðánh b¯n kh±ng  by lishilong 2016-8-23
local EQUIP_SHENQI_BEGIN = 10300000
local EQUIP_SHENQI_END = 10399999

local g_EquipBaoshiChange_Equip_TypeList =
{
	[1]  = { name="#{WBSS_120727_34}", gemConIndex=0,  equipIndex=0,  },    --- ??
	[2]  = { name="#{WBSS_120727_26}", gemConIndex=11, equipIndex=14, },    --- ??
	[3]  = { name="#{WBSS_120727_30}", gemConIndex=6,  equipIndex=6,  },    --- ?????
	[4]  = { name="#{WBSS_120727_31}", gemConIndex=8,  equipIndex=11, },    --- ?????
	[5]  = { name="#{WBSS_120727_32}", gemConIndex=9,  equipIndex=12, },    --- ?????
	[6]  = { name="#{WBSS_120727_33}", gemConIndex=10, equipIndex=13, },    --- ?????
	[7]  = { name="#{WBSS_120727_35}", gemConIndex=2,  equipIndex=2,  },    --- ??
	[8]  = { name="#{WBSS_120727_24}", gemConIndex=1,  equipIndex=1,  },    --- ??
	[9]  = { name="#{WBSS_120727_25}", gemConIndex=12, equipIndex=15, },    --- ??
	[10] = { name="#{WBSS_120727_27}", gemConIndex=3,  equipIndex=3,  },    --- ??
	[11] = { name="#{WBSS_120727_28}", gemConIndex=5,  equipIndex=5,  },    --- ??
	[12] = { name="#{WBSS_120727_29}", gemConIndex=4,  equipIndex=4,  },    --- ??
	[13] = { name="#{WBSS_120727_36}", gemConIndex=7,  equipIndex=7,  },    --- ??
	[14] = { name="#{WBSS_120727_37}", gemConIndex=13, equipIndex=17, },    --- ??
	[15] = { name="#{WBSS_120727_39}", gemConIndex=15, equipIndex=9, },    --- ??
	[16] = { name="#{WBSS_120727_38}", gemConIndex=14, equipIndex=18, },    --- ??
	[17] = { name="#{BHZB_140521_241}", gemConIndex=16, equipIndex=10, },    --- ?? 
	[18] = { name="#{HXYSJ_141031_131}", gemConIndex=17, equipIndex=21, },    --- ???
	[19] = { name="#{WBSS_230829_01}", gemConIndex=18, equipIndex=23, },    --- ????
}

--kinh ði¬n bän ð° phiªn tß li®u s¯ng
local g_EquipBaoshiChange_UnActived_Image  = "set:Agname3 image:BaoShiCheckFeng"    --- ???
local g_EquipBaoshiChange_Actived_Image    = "set:UIIcons image:Equip_Ring"      --- ???????????

local g_EquipBaoshiChange_WanbaoXiangqian_Fu = 30900125     --- ?????ID

function EquipBaoshiChange_PreLoad()
    this:RegisterEvent("EQUIP_BAOSHI_CHANGE");
    this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false);
    this:RegisterEvent("UI_COMMAND");
    this:RegisterEvent("GEM_CONTAINER_REFRESH");
    this:RegisterEvent("REFRESH_EQUIP");

    this:RegisterEvent("OBJECT_CARED_EVENT",false);
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
end

function EquipBaoshiChange_OnLoad()



    g_EquipBaoshiChange_Frame_UnifiedPosition = EquipBaoshiChange_Frame:GetProperty( "UnifiedPosition" )

    g_EquipBaoshiChange_Equip_Gems[1]     = EquipBaoshiChange_Special_Button1
    g_EquipBaoshiChange_Equip_Gems[2]     = EquipBaoshiChange_Special_Button2
    g_EquipBaoshiChange_Equip_Gems[3]     = EquipBaoshiChange_Special_Button3
    g_EquipBaoshiChange_Equip_Gems[4]     = EquipBaoshiChange_Special_Button4

    --- bäo t°n chính mình trang b¸ thßþng bäo thÕch tin tÑc
    g_EquipBaoshiChange_Equip_Info =
    {
        isEquiped       = 0,  --- ?????
        holeNum         = 0,  --- ???
        gemNum          = 0,  --- ???????
        canStilettoFour = 1,  --- ??????
        equipPoint      = -1, --- ?????
        containerPos    = -1, --- ??????
        gemInfo         =     --- ?????????
        {
            [1] = { gemIndex = 0, gemType = -1, },
            [2] = { gemIndex = 0, gemType = -1, },
            [3] = { gemIndex = 0, gemType = -1, },
            [4] = { gemIndex = 0, gemType = -1, },
        },
    }

    g_EquipBaoshiChange_Container_Gems[1] = EquipBaoshiChange_Special_Button6
    g_EquipBaoshiChange_Container_Gems[2] = EquipBaoshiChange_Special_Button7
    g_EquipBaoshiChange_Container_Gems[3] = EquipBaoshiChange_Special_Button8
    g_EquipBaoshiChange_Container_Gems[4] = EquipBaoshiChange_Special_Button9

    g_EquipBaoshiChange_Container_Animates[1] = BaoShiCheck1
    g_EquipBaoshiChange_Container_Animates[2] = BaoShiCheck2
    g_EquipBaoshiChange_Container_Animates[3] = BaoShiCheck3
    g_EquipBaoshiChange_Container_Animates[4] = BaoShiCheck4

    g_EquipBaoshiChange_Container_Info =
    {
        --- actionID, tay nãi v¸ trí, hay không ðã ðßþc khäm, bäo thÕch loÕi hình
        [1] = { actionID = -1, bagIndex = -1, isAlreadyFixed = 0, gemType = -1, },
        [2] = { actionID = -1, bagIndex = -1, isAlreadyFixed = 0, gemType = -1, },
        [3] = { actionID = -1, bagIndex = -1, isAlreadyFixed = 0, gemType = -1, },
        [4] = { actionID = -1, bagIndex = -1, isAlreadyFixed = 0, gemType = -1, },
    }

    EquipBaoshiChange_tishi   : SetText( "" )
    EquipBaoshiChange_static3 : SetText( "" )
    EquipBaoshiChange_static3 : Hide()
    
    g_EquipBaoshiChange_YuanBaoPay = 1;
    EquipBaoshiChange_YuanBaoPay:SetCheck(g_EquipBaoshiChange_YuanBaoPay)
end

-- OnEvent
function EquipBaoshiChange_OnEvent(event)
    if ( event == "UI_COMMAND" ) and tonumber( arg0 ) == g_EquipBaoshiChange_SERVER_CONTROL_1 then
        if ( this : IsVisible() ) then
        		g_EquipBaoshiChange_YuanBaoPay = EquipBaoshiChange_YuanBaoPay:GetCheck();
            this:Hide()
        end
        EquipBaoshiChange_Update()
        if g_EquipBaoshiChange_YuanBaoPay == 1 or g_EquipBaoshiChange_YuanBaoPay == 0 then
					EquipBaoshiChange_YuanBaoPay:SetCheck(g_EquipBaoshiChange_YuanBaoPay)
				end
        this : Show()
        g_EquipBaoshiChange_ObjCared = -1
        local xx = Get_XParam_INT( 0 )
        g_EquipBaoshiChange_ObjCared = DataPool : GetNPCIDByServerID( xx )
        if g_EquipBaoshiChange_ObjCared == -1 then
            return
        end
        EquipBaoshiChange_BeginCareObject( g_EquipBaoshiChange_ObjCared )
        --- hay không là l¥n ð¥u tiên Tá Khai
        local isFirstOpen = Get_XParam_INT( 1 )
        --- nªu là l¥n ð¥u tiên Tá Khai, c¥n b¡n ra chï dçn
        if isFirstOpen == 0 then
            -- EquipBaoshiChange_OpenFreshManGuide()
        end
    elseif ( event == "UI_COMMAND" ) and tonumber( arg0 ) == 2012081302 then
        if ( this : IsVisible() ) then
            EquipBaoshiChange_EquipSel( )
        end
    elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if(tonumber(arg0) ~= g_EquipBaoshiChange_ObjCared) then
			return;
		end

		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
		    --hüy bö quan tâm
    		EquipBaoshiChange_OnClosed()
		end
     elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 and this:IsVisible()) then
		if arg1 == nil then
			return
		end
        EquipBaoshiChange_PutInGem(tonumber(arg1))
    elseif ( event == "RESUME_ENCHASE_GEM_EX" ) then
		if arg0 ~= nil then
            arg0 = arg0 - 110
            EquipBaoshiChange_Resume( arg0 )
		end
    elseif ( event == "GEM_CONTAINER_REFRESH" ) then
        if ( this : IsVisible() ) then
            EquipBaoshiChange_EquipSel( )
        end
    elseif ( event == "REFRESH_EQUIP" ) then
        if ( this:IsVisible() ) then
            EquipBaoshiChange_EquipSel( )
        end
	elseif event == "HIDE_ON_SCENE_TRANSED"  then
        EquipBaoshiChange_OnClosed()
	elseif (event == "ADJEST_UI_POS" ) then
		EquipBaoshiChange_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		EquipBaoshiChange_On_ResetPos()
	end
end

function EquipBaoshiChange_Update(  )
    --- trùng thiªt trang b¸ hÕ lÕp li®t bi¬u
    EquipBaoshiChange_zhuangbeixiala : ResetList ()
    for i = 1, table.getn( g_EquipBaoshiChange_Equip_TypeList ) do
        EquipBaoshiChange_zhuangbeixiala : AddTextItem( g_EquipBaoshiChange_Equip_TypeList[i].name, i - 1 )
    end
    --- cam ch¸u lña ch÷n ngß¶i thÑ nh¤t
    EquipBaoshiChange_zhuangbeixiala : SetCurrentSelect( 0 )
    EquipBaoshiChange_EquipSel( )
end

function EquipBaoshiChange_EquipSel( )
    EquipBaoshiChange_Clear()

    --- chuy¬n hoán Vi lña ch÷n ngß¶i nào trang b¸
    local _, curSel = EquipBaoshiChange_zhuangbeixiala : GetCurrentSelect( )
    if curSel == nil or curSel < 0 or curSel > table.getn( g_EquipBaoshiChange_Equip_TypeList ) then
        return
    end
    --- chú: Kh±ng ki®n hß¾ng dçn tra cÑu là t× 0 b¡t ð¥u Ðích
    curSel = curSel + 1
    local curEquipIndex  = g_EquipBaoshiChange_Equip_TypeList[curSel].equipIndex
    local curGemConIndex = g_EquipBaoshiChange_Equip_TypeList[curSel].gemConIndex

    local itemTblIdx     = PlayerPackage : GetWearedEquip_ItemTableIndex( curEquipIndex )
    -- --- hay không là ám khí
    -- local bIsDark        = LifeAbility : IsWearedEquipDark( curEquipIndex )
    -- --- hay không là hào hi®p ¤n
    -- local bIsHXY        = LifeAbility : IsWearedEquipHXY( curEquipIndex )
    --- hoãn t°n trang b¸ s¯ li®u
    g_EquipBaoshiChange_Equip_Info.equipPoint   = curEquipIndex
    g_EquipBaoshiChange_Equip_Info.containerPos = curGemConIndex

    local ActionID, nItemID, gemTblIdx
    --- bi¬u hi®n trang b¸ thßþng bäo thÕch
    if itemTblIdx > 0 then
        local holeCount  = PlayerPackage : GetWearedEquip_HoleCount( curEquipIndex )
        g_EquipBaoshiChange_Equip_Info.isEquiped = 1
        g_EquipBaoshiChange_Equip_Info.holeNum   = holeCount
        --- v¾i 1~4kh±ng  tiªn hành biªn|l¥n l¸ch
        for i = 1, 4 do
            nItemID = PlayerPackage : GetSplitGem_GemEx (curEquipIndex, i-1 );
            --- nªu có bäo thÕch
			if nItemID ~= -1 then
			    ActionID = DataPool:CreateActionItemForShow( nItemID ,1);
				g_EquipBaoshiChange_Equip_Gems[i] : SetActionItem( ActionID:GetID() );
                --gemTblIdx = LifeAbility : GetSplitGem_GemIndex ( i - 1 );

                --- hoãn t°n trang b¸ s¯ li®u
                g_EquipBaoshiChange_Equip_Info.gemNum      = 1 + g_EquipBaoshiChange_Equip_Info.gemNum
                g_EquipBaoshiChange_Equip_Info.gemInfo[i].gemIndex = nItemID
                g_EquipBaoshiChange_Equip_Info.gemInfo[i].gemType  = EquipBaoshiChange_GetGemTypeByIndex( nItemID )
            --- không có bäo thÕch
            else
                --- chßa m· ra kh±ng bi¬u hi®n phong ¤n trÕng thái
                if i > holeCount then
                    g_EquipBaoshiChange_Equip_Gems[i] : SetActionItem( -1 );
                    g_EquipBaoshiChange_Equip_Gems[i] : SetToolTip( "#{WBSS_120727_40}" )   --- ?????????
                    g_EquipBaoshiChange_Equip_Gems[i] : SetProperty( "BackImage",  g_EquipBaoshiChange_UnActived_Image )
                    --- ð® tÑ kh±ng ð£c thù phán ðoán
                    -- if i == 4 then
                        -- --- nªu không th¬ m· ra ð® tÑ kh±ng
                        -- if 0 == EquipBaoshiChange_Can_Stiletto_Four( itemTblIdx, bIsDark, bIsHXY ) then
                            -- g_EquipBaoshiChange_Equip_Gems[i]: SetToolTip("#{WBSS_120727_41}")   --- trang b¸ không th¬ m· ra ð® tÑ kh±ng
                            -- g_EquipBaoshiChange_Equip_Info.canStilettoFour = 0
                        -- end
                    -- end
                --- khai kh±ng chßa ðßþc khäm bäo thÕch t¡c ð¯i Ñng ô vuông ch² bi¬u hi®n Không ô vuông
                else
                    g_EquipBaoshiChange_Equip_Gems[i] : SetProperty( "BackImage",  g_EquipBaoshiChange_Actived_Image )
                    g_EquipBaoshiChange_Equip_Gems[i] : SetToolTip( "#{WBSS_120727_45}" )   --- ????????
                end
            end
		end
        EquipBaoshiChange_static3 : SetText( "" )
        EquipBaoshiChange_static3 : Hide()
    --- ngß¶i ch½i trß¾c m£t cûng không có m£c chï ð¸nh trang b¸
    else
        g_EquipBaoshiChange_Equip_Info.isEquiped = 0
        for i = 1, 4 do
            g_EquipBaoshiChange_Equip_Gems[i] : Hide()
        end
        EquipBaoshiChange_static3 : SetText( "#{WBSS_120727_13}" )
        EquipBaoshiChange_static3 : Show()
    end

    --- bi¬u hi®n trang b¸ v¸ thßþng bäo thÕch
    -- LifeAbility : GemContainer_Update()
    for i = 1, 4 do
        -- local gemConGemIndex, tmpGemType
        -- nItemID, gemConGemIndex, tmpGemType = LifeAbility : GetGemContainer_Gem( curGemConIndex, i - 1 )
        -- if nItemID ~= -1 then
            -- ActionID = DataPool : CreateActionItemForShow( nItemID )
            -- g_EquipBaoshiChange_Container_Gems[i] : SetActionItem( ActionID )
            -- g_EquipBaoshiChange_Container_Info[i].actionID  = ActionID
            -- g_EquipBaoshiChange_Container_Info[i].bagIndex  = -1
            -- g_EquipBaoshiChange_Container_Info[i].isAlreadyFixed = 1
            -- g_EquipBaoshiChange_Container_Info[i].gemType   = tmpGemType
            -- g_EquipBaoshiChange_Container_Gems[i] : SetProperty("DraggingEnabled","False")
            -- g_EquipBaoshiChange_Container_Animates[i] : Hide()
        -- else
            g_EquipBaoshiChange_Container_Gems[i] : SetActionItem( -1 )
            g_EquipBaoshiChange_Container_Gems[i] : SetToolTip( "#{WBSS_120727_42}" )   --- ????????
            g_EquipBaoshiChange_Container_Info[i].actionID  = -1
            g_EquipBaoshiChange_Container_Info[i].bagIndex  = -1
            g_EquipBaoshiChange_Container_Info[i].isAlreadyFixed = 0
            g_EquipBaoshiChange_Container_Info[i].gemType   = -1
            g_EquipBaoshiChange_Container_Animates[i] : Hide()
        -- end
    end

    --- ð±i m¾i nêu lên tin tÑc bi¬u hi®n
    EquipBaoshiChange_UpdateHints( curSel )
end

function EquipBaoshiChange_Clear(  )
    for i = 1, 4 do
        local bagIndex = g_EquipBaoshiChange_Container_Info[i].bagIndex
        if bagIndex >= 0 then
            LifeAbility : Lock_Packet_Item( bagIndex, 0 )
        end
    end

    for i=1, 4 do
        g_EquipBaoshiChange_Equip_Gems[i]     : SetActionItem( -1 )
        g_EquipBaoshiChange_Equip_Gems[i]     : Show()
        g_EquipBaoshiChange_Container_Gems[i] : SetActionItem( -1 )
        g_EquipBaoshiChange_Container_Gems[i] : Show()
        g_EquipBaoshiChange_Container_Gems[i] : SetProperty("DraggingEnabled","True")
        g_EquipBaoshiChange_Container_Animates[i] : Hide()
    end

    g_EquipBaoshiChange_Container_Info =
    {
        [1] = { actionID = -1, bagIndex = -1, isAlreadyFixed = 0, gemType = -1, },
        [2] = { actionID = -1, bagIndex = -1, isAlreadyFixed = 0, gemType = -1, },
        [3] = { actionID = -1, bagIndex = -1, isAlreadyFixed = 0, gemType = -1, },
        [4] = { actionID = -1, bagIndex = -1, isAlreadyFixed = 0, gemType = -1, },
    }

    g_EquipBaoshiChange_Equip_Info =
    {
        isEquiped       = 0,  --- ?????
        holeNum         = 0,  --- ???
        gemNum          = 0,  --- ???????
        canStilettoFour = 1,  --- ??????
        equipPoint      = -1, --- ????????
        gemInfo         =     --- ?????????
        {
            [1] = { gemIndex = 0, gemType = -1, },
            [2] = { gemIndex = 0, gemType = -1, },
            [3] = { gemIndex = 0, gemType = -1, },
            [4] = { gemIndex = 0, gemType = -1, },
        },
    }

    EquipBaoshiChange_tishi   : SetText( "" )
    EquipBaoshiChange_static3 : SetText( "" )
    EquipBaoshiChange_static3 : Hide()

    g_EquipBaoshiChange_NeedHint = 0
end

function EquipBaoshiChange_OnClosed()
    EquipBaoshiChange_Clear(  )
    g_EquipBaoshiChange_YuanBaoPay = EquipBaoshiChange_YuanBaoPay:GetCheck();
    this:Hide()
    return
end

function EquipBaoshiChange_On_ResetPos()
    EquipBaoshiChange_Frame:SetProperty( "UnifiedPosition", g_EquipBaoshiChange_Frame_UnifiedPosition )
    return
end

--- nªu là hæu ki®n ðan ðánh
function EquipBaoshiChange_Handle_RClicked( bagIdx, equipPoint, gemConIndex, typeListIndex )

	--ti«n trä phân kÏ bäo thÕch
	local bBP_Gem = BudgetPlanGem: IsBudgetPlanGem( bagIdx )
	if bBP_Gem > 0 then
		PushDebugMessage("#{FQBS_140508_53}")
		return
	end

    local gemIndex = PlayerPackage : GetItemTableIndex( bagIdx )
    local gem_type = LifeAbility : Get_Gem_Level( bagIdx, 2 )
    --- 1.  Phán ðoán trß¾c m£t bäo thÕch loÕi hình hay không có th¬ ðßþc khäm ðªn v§y trang b¸ v¸ thßþng
    if 0 == EquipBaoshiChange_Can_Gem_BePutIn( gem_type, equipPoint ) then
        local gemName = LifeAbility : Get_GemName( bagIdx )
        ---%S0 trang b¸ v¸ thßþng không th¬ ðßþc khäm%S1
        local strText = ScriptGlobal_Format( "#{WBSS_120727_55}", g_EquipBaoshiChange_Equip_TypeList[typeListIndex].name, gemName )
        PushDebugMessage( strText ) --- ????????????????X????????X???
        return
    end

    --- 1.  Phán ðoán trß¾c m£t trang b¸ v¸ hay không có còn th×a kh±ng v¸
    local firstThreeNum = 0
    local isExistSameType = 0
    for i = 1, 3 do
        --- bän ghi chép có bao nhiêu không v¸
        if g_EquipBaoshiChange_Container_Info[i].actionID ~= -1 then
            firstThreeNum = firstThreeNum + 1
        end
        --- hay không có ð°ng loÕi hình bäo thÕch
        if g_EquipBaoshiChange_Container_Info[i].gemType == gem_type then
            isExistSameType = 1
        end
    end

    --- 2.  Phán ðoán có không ð¬ vào ð® tÑ không v¸
    local canBeInForthHole = EquipBaoshiChange_Can_BePutInForthHole( gemIndex )

    --- 3.  Ti«n 3 cái không v¸ ð¥y
    if firstThreeNum >= 3 then
        --- ð® tÑ không v¸ cûng ð¥y
        if g_EquipBaoshiChange_Container_Info[4].actionID ~= -1 then
            PushDebugMessage( "#{WBSS_120727_56}" )     --- ?????????????????????????????
            return
        else
            --- phán ðoán có không ð¬ vào ð® tÑ không v¸
            if canBeInForthHole == 0 then
                PushDebugMessage( "#{WBSS_120727_57}" )     --- ??????????????
                return
            else
                --- hi®n tÕi r¯t cøc có th¬ ð¬ vào ð® tÑ kh±ng 
                local theActionItem = EnumAction( bagIdx, "packageitem" )
                g_EquipBaoshiChange_Container_Gems[4] : SetActionItem( theActionItem:GetID() )
                LifeAbility:Lock_Packet_Item( bagIdx, 1 )
                g_EquipBaoshiChange_Container_Info[4].actionID  = theActionItem:GetID()
                g_EquipBaoshiChange_Container_Info[4].bagIndex  = bagIdx
                g_EquipBaoshiChange_Container_Info[4].isAlreadyFixed = 0
                g_EquipBaoshiChange_Container_Info[4].gemType   = LifeAbility : Get_Gem_Level( bagIdx, 2 )
                g_EquipBaoshiChange_Container_Animates[4] : Show()
                return
            end
        end
    end

    --- 4.  Phán ðoán ti«n ba kh±ng trung hay không có ð°ng loÕi hình bäo thÕch
    if isExistSameType == 1 then
        --- thêm vào thêm ði«u phán ðoán, vì thöa mãn bày ra nhu c¥u
        if g_EquipBaoshiChange_Container_Info[4].actionID ~= -1 then
                PushDebugMessage( "#{WBSS_120727_58}" )     --- ?????????????
                return
        end

        --- không th¬ ð¬ vào ð® tÑ kh±ng
        if canBeInForthHole == 0 then
            PushDebugMessage( "#{WBSS_120727_57}" )     --- ??????????????
            return
        --- ð¬ vào ð® tÑ kh±ng
        else
            --- ð® tÑ không v¸ cûng ð¥y
            if g_EquipBaoshiChange_Container_Info[4].actionID ~= -1 then
                PushDebugMessage( "#{WBSS_120727_58}" )     --- ?????????????
                return
            else
                --- hi®n tÕi r¯t cøc có th¬ ð¬ vào ð® tÑ kh±ng 
                local theActionItem = EnumAction( bagIdx, "packageitem" )
                g_EquipBaoshiChange_Container_Gems[4] : SetActionItem( theActionItem:GetID() )
                LifeAbility:Lock_Packet_Item( bagIdx, 1 )
                g_EquipBaoshiChange_Container_Info[4].actionID  = theActionItem:GetID()
                g_EquipBaoshiChange_Container_Info[4].bagIndex  = bagIdx
                g_EquipBaoshiChange_Container_Info[4].isAlreadyFixed = 0
                g_EquipBaoshiChange_Container_Info[4].gemType   = LifeAbility : Get_Gem_Level( bagIdx, 2 )
                g_EquipBaoshiChange_Container_Animates[4] : Show()
            end
        end
    --- ti«n ba kh±ng trung không có ð°ng loÕi hình bäo thÕch
    else
        --- trß¾c tìm vû khí thßþng ð°ng loÕi hình bäo thÕch v¸ trí ðßþc khäm
        for i = 1, 3 do
            if g_EquipBaoshiChange_Equip_Info.gemInfo[i].gemType == gem_type and g_EquipBaoshiChange_Container_Info[i].actionID == -1  then
                local theActionItem = EnumAction( bagIdx, "packageitem" )
                g_EquipBaoshiChange_Container_Gems[i] : SetActionItem( theActionItem:GetID() )
                LifeAbility:Lock_Packet_Item( bagIdx, 1 )
                g_EquipBaoshiChange_Container_Info[i].actionID  = theActionItem:GetID()
                g_EquipBaoshiChange_Container_Info[i].bagIndex  = bagIdx
                g_EquipBaoshiChange_Container_Info[i].isAlreadyFixed = 0
                g_EquipBaoshiChange_Container_Info[i].gemType   = LifeAbility : Get_Gem_Level( bagIdx, 2 )
                g_EquipBaoshiChange_Container_Animates[i] : Show()
                return
            end
        end

        --- nªu không có, tùy ti®n tìm cái ch² tr¯ng phóng
        for i = 1, 3 do
            if g_EquipBaoshiChange_Container_Info[i].actionID == -1 then
                local theActionItem = EnumAction( bagIdx, "packageitem" )
                g_EquipBaoshiChange_Container_Gems[i] : SetActionItem( theActionItem:GetID() )
                LifeAbility:Lock_Packet_Item( bagIdx, 1 )
                g_EquipBaoshiChange_Container_Info[i].actionID  = theActionItem:GetID()
                g_EquipBaoshiChange_Container_Info[i].bagIndex  = bagIdx
                g_EquipBaoshiChange_Container_Info[i].isAlreadyFixed = 0
                g_EquipBaoshiChange_Container_Info[i].gemType   = LifeAbility : Get_Gem_Level( bagIdx, 2 )
                g_EquipBaoshiChange_Container_Animates[i] : Show()
                break
            end
        end
    end
end
--- nªu là t× tay nãi tha túm ðªn trang b¸ v¸
function EquipBaoshiChange_Handle_Drag( bagIdx, equipPoint, gemConIndex, typeListIndex, conIdx1, conIdx2 )
	--ti«n trä phân kÏ bäo thÕch
	local bBP_Gem = BudgetPlanGem: IsBudgetPlanGem( bagIdx )
	if bBP_Gem > 0 then
		PushDebugMessage("#{FQBS_140508_53}")
		return
	end

    --- nh§n ðßþc ð¯i Ñng kh±ng ki®n hß¾ng dçn tra cÑu
    local btnIndex = conIdx1 - 115
    if btnIndex < 1 or btnIndex > 4 then
        return
    end

    --- phán ðoán trß¾c m£t bäo thÕch loÕi hình hay không có th¬ ðßþc khäm ðªn v§y trang b¸ v¸ thßþng
    local gemIndex = PlayerPackage : GetItemTableIndex( bagIdx )
    local gem_type = LifeAbility : Get_Gem_Level( bagIdx, 2 )
    if 0 == EquipBaoshiChange_Can_Gem_BePutIn( gem_type, equipPoint ) then
        local gemName = LifeAbility : Get_GemName( bagIdx )
        ---%S0 trang b¸ v¸ thßþng không th¬ ðßþc khäm%S1
        local strText = ScriptGlobal_Format( "#{WBSS_120727_55}", g_EquipBaoshiChange_Equip_TypeList[typeListIndex].name, gemName )
        PushDebugMessage( strText ) --- ????????????????X????????X???

        return
    end

    --- hay không là ði phía trß¾c ba kh±ng thßþng tha
    local isTryPutFirstThree = 0
    if btnIndex >= 1 and btnIndex <= 3 then
        --- hay không cùng ti«n ba loÕi bäo thÕch cùng loÕi loÕi hình
        if 1 == EquipBaoshiChange_Is_FristThree_Have_SameType( gem_type, btnIndex ) then
            PushDebugMessage( "#{WBSS_120727_58}" )         --- ?????????????
            return
        end
    --- hß¾ng ð® tÑ kh±ng thßþng tha
    else
        local canBeInForthHole = EquipBaoshiChange_Can_BePutInForthHole( gemIndex )
        if canBeInForthHole == 0 then
            PushDebugMessage( "#{WBSS_120727_57}" )     --- ??????????????
            return
        end
    end

    --- nªu là: Tha túm ðªn ðã ðßþc khäm bäo thÕch trang b¸ v¸ kh±ng v¸
    if g_EquipBaoshiChange_Container_Info[btnIndex].isAlreadyFixed == 1 then
        PushDebugMessage( "#{WBSS_120727_51}" )         --- ???????????
        return
    end

    --- nªu là không v¸
    if g_EquipBaoshiChange_Container_Info[btnIndex].actionID < 0 then
        local theActionItem = EnumAction( bagIdx, "packageitem" )
        if theActionItem:GetID() ~= 0 then
            --- trß¾c thiªt trí kh±ng ki®n
            LifeAbility : Lock_Packet_Item( bagIdx, 1 )
            g_EquipBaoshiChange_Container_Gems[btnIndex] : SetActionItem( theActionItem:GetID() )
            g_EquipBaoshiChange_Container_Animates[btnIndex] : Show()
            --- thiªt trí hoãn t°n s¯ li®u
            g_EquipBaoshiChange_Container_Info[btnIndex].actionID  = theActionItem:GetID()
            g_EquipBaoshiChange_Container_Info[btnIndex].bagIndex  = bagIdx
            g_EquipBaoshiChange_Container_Info[btnIndex].isAlreadyFixed = 0
            g_EquipBaoshiChange_Container_Info[btnIndex].gemType   = LifeAbility : Get_Gem_Level( bagIdx, 2 );
        end
        return
    --- nªu ðã ð¬ vào qua bäo thÕch
    else
        local theActionItem = EnumAction( bagIdx, "packageitem" )
        if theActionItem:GetID() ~= 0 then
            --- trß¾c thiªt trí kh±ng ki®n
            --- trß¾c ðem nguyên lai mông h°ng phóng thích
            LifeAbility:Lock_Packet_Item( g_EquipBaoshiChange_Container_Info[btnIndex].bagIndex, 0 )
            --- Tái khóa trú Tân Ðích
            LifeAbility:Lock_Packet_Item( bagIdx, 1 )
            g_EquipBaoshiChange_Container_Gems[btnIndex] : SetActionItem( theActionItem:GetID() )
            g_EquipBaoshiChange_Container_Animates[btnIndex] : Show()
            --- thiªt trí hoãn t°n s¯ li®u
            g_EquipBaoshiChange_Container_Info[btnIndex].actionID  = theActionItem:GetID()
            g_EquipBaoshiChange_Container_Info[btnIndex].bagIndex  = bagIdx
            g_EquipBaoshiChange_Container_Info[btnIndex].isAlreadyFixed = 0
            g_EquipBaoshiChange_Container_Info[btnIndex].gemType   = LifeAbility : Get_Gem_Level( bagIdx, 2 );
        end
        return
    end

end
--- nªu là t× tay nãi tha túm ðªn trang b¸ v¸
function EquipBaoshiChange_Handle_Switch( bagIdx, equipPoint, gemConIndex, typeListIndex, conIdx1, conIdx2 )
    --- nh§n ðßþc ð¯i Ñng kh±ng ki®n hß¾ng dçn tra cÑu
    local srcBtnIndex = conIdx1 - 115
    local dstBtnIndex = conIdx2 - 115
    if srcBtnIndex < 1 or srcBtnIndex > 4 or dstBtnIndex < 1 or dstBtnIndex > 4 or srcBtnIndex == dstBtnIndex then
        return
    end

    --- nguyên v¸ trí là ðã ðßþc khäm Ðích
    if g_EquipBaoshiChange_Container_Info[srcBtnIndex].isAlreadyFixed == 1 then
        return
    end

    --- møc tiêu v¸ trí là ðã ðßþc khäm qua
    if g_EquipBaoshiChange_Container_Info[dstBtnIndex].isAlreadyFixed == 1 then
        PushDebugMessage( "#{WBSS_120727_51}" )         --- ???????????
        return
    end

    --- møc tiêu v¸ trí là không v¸
    if g_EquipBaoshiChange_Container_Info[dstBtnIndex].actionID < 0 then
        --- møc tiêu là ð® tÑ kh±ng
        if dstBtnIndex == 4 then
            local srcBagIdx = g_EquipBaoshiChange_Container_Info[srcBtnIndex].bagIndex
            local gemIndex  = PlayerPackage : GetItemTableIndex( srcBagIdx )
            if EquipBaoshiChange_Can_BePutInForthHole( gemIndex ) == 0 then
                PushDebugMessage( "#{WBSS_120727_57}" )     --- ??????????????
                return
            end
        end

        local dstActionID = g_EquipBaoshiChange_Container_Info[srcBtnIndex].actionID
        local dstBagIdx   = g_EquipBaoshiChange_Container_Info[srcBtnIndex].bagIndex
        local dstGemType  = g_EquipBaoshiChange_Container_Info[srcBtnIndex].gemType

        --- hay không s¨ xu¤t hi®n ba loÕi ð°ng dÕng bäo thÕch
        for i = 1, 3 do
            if i ~= srcBtnIndex and g_EquipBaoshiChange_Container_Info[i].gemType == dstGemType then
                PushDebugMessage( "#{WBSS_120727_58}" )     --- ?????????????
                return
            end
        end

        --- trß¾c thiªt trí møc tiêu s¯ li®u
        g_EquipBaoshiChange_Container_Info[dstBtnIndex].actionID  = dstActionID
        g_EquipBaoshiChange_Container_Info[dstBtnIndex].bagIndex  = dstBagIdx
        g_EquipBaoshiChange_Container_Info[dstBtnIndex].isAlreadyFixed = 0
        g_EquipBaoshiChange_Container_Info[dstBtnIndex].gemType   = dstGemType
        --- thiªt trí møc tiêu kh±ng ki®n
        g_EquipBaoshiChange_Container_Gems[dstBtnIndex] : SetActionItem( dstActionID )
        g_EquipBaoshiChange_Container_Animates[dstBtnIndex] : Show()
        --- Tái thiªt trí nguyên s¯ li®u
        g_EquipBaoshiChange_Container_Info[srcBtnIndex].actionID  = -1
        g_EquipBaoshiChange_Container_Info[srcBtnIndex].bagIndex  = -1
        g_EquipBaoshiChange_Container_Info[srcBtnIndex].isAlreadyFixed = 0
        g_EquipBaoshiChange_Container_Info[srcBtnIndex].gemType   = -1
        --- thiªt trí nguyên kh±ng ki®n
        g_EquipBaoshiChange_Container_Gems[srcBtnIndex] : SetActionItem( -1 )
        g_EquipBaoshiChange_Container_Animates[srcBtnIndex] : Hide()

        return
    --- møc tiêu v¸ trí có bäo thÕch
    else
        local dstActionID = g_EquipBaoshiChange_Container_Info[srcBtnIndex].actionID
        local dstBagIdx   = g_EquipBaoshiChange_Container_Info[srcBtnIndex].bagIndex
        local dstGemType  = g_EquipBaoshiChange_Container_Info[srcBtnIndex].gemType
        local dstGemIndex = PlayerPackage : GetItemTableIndex( dstBagIdx )

        local srcActionID = g_EquipBaoshiChange_Container_Info[dstBtnIndex].actionID
        local srcBagIdx   = g_EquipBaoshiChange_Container_Info[dstBtnIndex].bagIndex
        local srcGemType  = g_EquipBaoshiChange_Container_Info[dstBtnIndex].gemType
        local srcGemIndex = PlayerPackage : GetItemTableIndex( srcBagIdx )

        --- hay không là cùng ð® tÑ kh±ng nµp lên ð±i
        --- nªu là t× ð® tÑ kh±ng hß¾ng m£t khác kh±ng tha
        if srcBtnIndex == 4 then
            --- møc tiêu hay không có th¬ ðßþc khäm · ð® tÑ kh±ng
            if EquipBaoshiChange_Can_BePutInForthHole( srcGemIndex ) == 0 then
                PushDebugMessage( "#{WBSS_120727_57}" )     --- ??????????????
                return
            end
            --- nguyên hay không cùng m£t khác hai cái kh±ng ð°ng loÕi hình
            for i = 1, 3 do
                if i ~= dstBtnIndex and g_EquipBaoshiChange_Container_Info[i].gemType == dstGemType then
                    PushDebugMessage( "#{WBSS_120727_58}" )     --- ?????????????
                    return
                end
            end

            --- nªu là t× m£t khác ð¸a phß½ng hß¾ng ð® tÑ kh±ng tha
        elseif dstBtnIndex == 4 then
            --- nguyên bäo thÕch có không ðßþc khäm · ð® tÑ kh±ng
            if EquipBaoshiChange_Can_BePutInForthHole( dstGemIndex ) == 0 then
                PushDebugMessage( "#{WBSS_120727_57}" )     --- ??????????????
                return
            end
            --- møc tiêu hay không cùng m£t khác hai cái kh±ng ð°ng loÕi hình
            for i = 1, 3 do
                if i ~= srcBtnIndex and g_EquipBaoshiChange_Container_Info[i].gemType == srcGemType then
                    PushDebugMessage( "#{WBSS_120727_58}" )     --- ?????????????
                    return
                end
            end
        end

        --- trß¾c thiªt trí møc tiêu s¯ li®u
        g_EquipBaoshiChange_Container_Info[dstBtnIndex].actionID  = dstActionID
        g_EquipBaoshiChange_Container_Info[dstBtnIndex].bagIndex  = dstBagIdx
        g_EquipBaoshiChange_Container_Info[dstBtnIndex].isAlreadyFixed = 0
        g_EquipBaoshiChange_Container_Info[dstBtnIndex].gemType   = dstGemType
        --- thiªt trí møc tiêu kh±ng ki®n
        g_EquipBaoshiChange_Container_Gems[dstBtnIndex] : SetActionItem( dstActionID )
        g_EquipBaoshiChange_Container_Animates[dstBtnIndex] : Show()
        --- Tái thiªt trí nguyên s¯ li®u
        g_EquipBaoshiChange_Container_Info[srcBtnIndex].actionID  = srcActionID
        g_EquipBaoshiChange_Container_Info[srcBtnIndex].bagIndex  = srcBagIdx
        g_EquipBaoshiChange_Container_Info[srcBtnIndex].isAlreadyFixed = 0
        g_EquipBaoshiChange_Container_Info[srcBtnIndex].gemType   = srcGemType
        --- thiªt trí nguyên kh±ng ki®n
        g_EquipBaoshiChange_Container_Gems[srcBtnIndex] : SetActionItem( srcActionID )
        g_EquipBaoshiChange_Container_Animates[srcBtnIndex] : Show()

        return
    end
end

--- TODO: Phía dß¾i này hàm s¯ c¥n trùng c¤u, ca quá m®t möi, ngày mai lÕi ðªn lµng
--- n½i này conIdxlà 116, 117, 118, 119, phân bi®t ð¯i Ñng ð® 1, 2, 3, 4 cái kh±ng ki®n
function EquipBaoshiChange_PutInGem( type, bagIdx, conIdx1, conIdx2 )
     if bagIdx == nil then
        return
    end

    --- hay không là có hi®u trang b¸
    local equipPoint = g_EquipBaoshiChange_Equip_Info.equipPoint
    if equipPoint == -1 or equipPoint == 8 or equipPoint == 9 or equipPoint == 10 or equipPoint == 16 then
		return
    end

    local gemConIndex   = g_EquipBaoshiChange_Equip_Info.containerPos
    --- nh§n ðßþc · TypeListbên trong hß¾ng dçn tra cÑu
    local typeListIndex = 1
    for i = 1, table.getn( g_EquipBaoshiChange_Equip_TypeList ) do
        if g_EquipBaoshiChange_Equip_TypeList[i].gemConIndex == gemConIndex then
            typeListIndex = i
            break
        end
    end

    --- nªu là hæu ki®n ðan ðánh
    EquipBaoshiChange_Handle_RClicked( bagIdx, equipPoint, gemConIndex, typeListIndex )


    --- ð±i m¾i nêu lên tin tÑc
    EquipBaoshiChange_UpdateHints( typeListIndex )

    g_EquipBaoshiChange_NeedHint = 0

    return
end

function EquipBaoshiChange_SetHints()

end

function EquipBaoshiChange_OK_Clicked()
    --- phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	--- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end

    --- phán ðoán ngß¶i ch½i c¤p b§c hay không l¾n h½n tß½ng ðß½ng C¤p 90
    local level = Player : GetData( "LEVEL" )
    if level < 90 then
        PushDebugMessage( "#{WBSS_120727_60}" ) --- ????????90???????????
        return
    end

    --- phán ðoán ngß¶i ch½i hay không ðã H÷c M£c trong bäo kh¯ tùy thân trao ð±i
    if 0 == EquipBaoshiChange_Is_Learned_Skill() then
        PushDebugMessage( "#{WBSS_120727_61}" ) --- ???????????????????
        return
    end

    --- phán ðoán trß¾c m£t trang b¸ v¸ hay không có lña ch÷n
    if g_EquipBaoshiChange_Equip_Info.equipPoint == -1 then
        PushDebugMessage( "#{WBSS_120727_62}" ) --- ????????????????
        return
    end

    --- phán ðoán trß¾c m£t hay không có ð¬ vào ðßþc khäm bäo thÕch
    local putGemNum = 0
    local curAlreadyFixed = 0
    for i = 1, 4 do
        if g_EquipBaoshiChange_Container_Info[i].isAlreadyFixed == 0 then
            if g_EquipBaoshiChange_Container_Info[i].bagIndex >= 0 then
                putGemNum = putGemNum + 1
            end
        else
            curAlreadyFixed = curAlreadyFixed + 1
        end
    end
    if curAlreadyFixed == 4 then
        PushDebugMessage( "#{WBSS_120727_99}" )     --- ??????4??????????????????
        return
    end

    if putGemNum <= 0 then
        PushDebugMessage( "#{WBSS_120727_63}" ) --- ??????????
        return
    end

    --- phía dß¾i này không phán ðoán, phía trß¾c ð¬ vào bäo thÕch th¶i ði¬m, ði«u ki®n ðã phán ðoán qua
    --- phán ðoán ti«n ba kh±ng hay không có ð°ng loÕi hình bäo thÕch
    --- phán ðoán ð® tÑ kh±ng hay không có ru-bi cùng huyªt tinh thÕch

    --- phán ðoán ngß¶i ch½i bao vây trung chßa thêm khóa M£c trong bäo kh¯ ðßþc khäm phù s¯ lßþng hay không l¾n h½n tß½ng ðß½ng ð¬ vào bäo thÕch s¯ lßþng
    --local curFuNum = PlayerPackage : CountAvailableItemByIDTable( g_EquipBaoshiChange_WanbaoXiangqian_Fu )
    --if curFuNum < putGemNum then
    --    if putGemNum == 1 then
    --        PushDebugMessage("#{WBSS_120727_64}")       --- bao vây trung khuyªt thiªu chßa thêm khóa M£c trong bäo kh¯ ðßþc khäm phù, không th¬ tiªn hành M£c trong bäo kh¯ ðßþc khäm
    --    else
    --        local strText = ScriptGlobal_Format( "#{WBSS_120727_65}", putGemNum, putGemNum )
    --        PushDebugMessage(strText) --- bao vây trung chßa thêm khóa M£c trong bäo kh¯ ðßþc khäm phù s¯ lßþng không ðü Xcái, không th¬ ð°ng th¶i ðßþc khäm Xcái bäo thÕch
    --    end
    --    return
    --end

    --if g_EquipBaoshiChange_NeedHint == 0 and curFuNum >= putGemNum then
    if g_EquipBaoshiChange_NeedHint == 0 then
        PushEvent( "GAMELOGIN_SYSTEM_INFO_OK", "#{WBSS_120727_92}", "-1" )
        g_EquipBaoshiChange_NeedHint = 1
    else
        Clear_XSCRIPT();
	        Set_XSCRIPT_Function_Name( "PutGemInContainer" );
		    Set_XSCRIPT_ScriptID( 889955 );
    		Set_XSCRIPT_Parameter( 0, g_EquipBaoshiChange_Equip_Info.containerPos    );         --- ???
	    	Set_XSCRIPT_Parameter( 1, g_EquipBaoshiChange_Container_Info[1].bagIndex );
		    Set_XSCRIPT_Parameter( 2, g_EquipBaoshiChange_Container_Info[2].bagIndex );
    		Set_XSCRIPT_Parameter( 3, g_EquipBaoshiChange_Container_Info[3].bagIndex );
	    	Set_XSCRIPT_Parameter( 4, g_EquipBaoshiChange_Container_Info[4].bagIndex );
	    	Set_XSCRIPT_Parameter( 5, tonumber(EquipBaoshiChange_YuanBaoPay:GetCheck()) );
		    Set_XSCRIPT_ParamCount( 6 );
        Send_XSCRIPT();
        --g_EquipBaoshiChange_NeedHint = 0
    end

end

function EquipBaoshiChange_Cancel_Clicked()

    EquipBaoshiChange_OnClosed()
end

function EquipBaoshiChange_Resume( index )
    if index == nil or index < 6 or index > 9 then
        return
    end
    index =  index - 5
    local bagIndex = g_EquipBaoshiChange_Container_Info[index].bagIndex
    if bagIndex >= 0 then
        LifeAbility : Lock_Packet_Item( bagIndex, 0 )
    else
        --- này ð¸a phß½ng bäo thÕch ð«u là ðã ðßþc khäm Ðích, không lên xØ lý
        return
    end
    g_EquipBaoshiChange_Container_Gems[index] : SetActionItem( -1 )
    g_EquipBaoshiChange_Container_Animates[index] : Hide()

    g_EquipBaoshiChange_Container_Info[index].actionID       = -1
    g_EquipBaoshiChange_Container_Info[index].bagIndex       = -1
    g_EquipBaoshiChange_Container_Info[index].isAlreadyFixed = 0
    g_EquipBaoshiChange_Container_Info[index].gemType        = -1

    --- ð±i m¾i nêu lên tin tÑc
    local typeListIndex = EquipBaoshiChange_GetTypeListIndex()
    EquipBaoshiChange_UpdateHints( typeListIndex )

    g_EquipBaoshiChange_NeedHint = 0

    return
end

-----------------------------------------------------------------------------------
--- phía dß¾i này ðó toàn bµ là phø trþ hàm s¯  AuxFunc
-----------------------------------------------------------------------------------
--- ngß¶i ch½i hay không h÷c xong mµt ki®n ð±i bäo thÕch kÛ nång
function EquipBaoshiChange_Is_Learned_Skill()
    local gemSwitchSkillID = 278

	if( Player:GetSkillInfo( gemSwitchSkillID, "learn") ) then
        return 1
	else
        return 0
	end
end

--- ti«n ba kh±ng bäo thÕch hay không t°n tÕi cùng loÕi loÕi hình
function EquipBaoshiChange_Is_FristThree_Have_SameType( gem_type, srcIndex )
    for i = 1, 3 do
        if g_EquipBaoshiChange_Container_Info[i].gemType == gem_type and i ~= srcIndex then
            return 1
        end
    end
    return 0
end

--- bäo thÕch có không b¸ ð¬ vào trang b¸ v¸
--- trang b¸ bäo thÕch ðßþc khäm ån kh¾p
local g_EquipBaoshiChange_EquipGemTable = {
    [0] = { 1, 2, 3, 4, 21 },
	[1] = { 11, 12, 13, 14 },
	[2] = { 11, 12, 13, 14 },
	[3] = { 11, 12, 13, 14 },
	[4] = { 11, 12, 13, 14 },
	[5] = { 11, 12, 13, 14 },
	[6] = { 1, 2, 3, 4, 21 },
	[7] = { 1, 2, 3, 4, 11, 12, 13, 14, 21 },
	[11] = { 1, 2, 3, 4, 21 },
	[12] = { 1, 2, 3, 4, 21 },
	[13] = { 1, 2, 3, 4, 21 },
	[14] = { 1, 2, 3, 4, 21 },
	[15] = { 11, 12, 13, 14 },
	[17] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21 },
	[18] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21 },
	[19] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21 },
	[20] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21 },
	[21] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21 },
	[23] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21 },
}
function EquipBaoshiChange_Can_Gem_BePutIn( gem_type, equipPoint )
    local passFlag = 0
    for i, gt in g_EquipBaoshiChange_EquipGemTable[equipPoint] do
        if gt == gem_type then
            passFlag = 1
            return 1
        end
    end

    --- thØ loÕi bäo thÕch không th¬ ð£t · thØ loÕi trang b¸ v¸ thßþng
    if passFlag == 0 then
        return 0
    end

    return 1
end

--- có không ð¬ vào ð® tÑ kh±ng
--- dß¾i ðây bäo thÕch không th¬ ðßþc khäm · ð® tÑ kh±ng thßþng
local g_EquipBaoshiChange_GemEmbed_four_ID = {
    --- ru-bi
    50113004,50213004,50313004,50413004,50513004,50613004,50713004,50813004,50913004,
    --- huyªt tinh thÕch
    50113006,50213006,50313006,50413006,50513006,50613006,50713006,50813006,50913006,
    --- ru-bi ·thông trong bäo kh¯
	50313010,50413010,50513010,50613010,50713010,50813010,50913010,
	--- huyªt tinh thÕch ·thông trong bäo kh¯
	50313012,50413012,50513012,50613012,50713012,50813012,50913012,
    }
function EquipBaoshiChange_Can_BePutInForthHole( gem_Index )
    for i, gt in g_EquipBaoshiChange_GemEmbed_four_ID do
        if gem_Index == gt then
            return 0
        end
    end
    return 1
end

--- li«n vì phán ðoán hÕ hay không có th¬ ðánh b¯n kh±ng
local g_EquipBaoshiChange_Stiletto_four_ID = {

																	10514091,10514092,10514093,10514094,10514095,10514096,10514097,10514098,10515090,10515091,
																	10515092,10515093,10515094,10515095,10515096,10515097,10515098,10521090,10521091,10521092,
																	10521093,10521094,10521095,10521096,10521097,10521098,10522090,10522091,10522092,10522093,
																	10522094,10522095,10522096,10522097,10522098,10523090,10523091,10523092,10523093,10523094,
																	10523095,10523096,10523097,10523098,10514090,
																	-- chØ ít vi, 2008. 6. 12. Tång thêm 102 th¥n khí khoan cñc hÕn
																	10300100,10300101,10300102, 10301100,10301101,10301102, 10301200,10301201,10301202,
																	10302100,10302101,10302102, 10303100,10303101,10303102, 10303200,10303201,10303202,
																	10304100,10304101,10304102, 10305100,10305101,10305102, 10305200,10305201,10305202,
																	10422016,10423024,10422149,	10422150,
																	--H° Khäi, 2008. 8. 29. Cû 100 bµ (nåm ki®n bµ) c§p Tân 96 bµ m· ra khoan cñc hÕn
																	10510009,10510019,10510029,10510039,10510049,10510059,10510069,10510079,10510089,10511009,
																	10511019,10511029,10511039,10511049,10511059,10511069,10511079,10511089,10512009,10512019,
																	10512029,10512039,10512049,10512059,10512069,10512079,10512089,10513009,10513019,10513029,
																	10513039,10513049,10513059,10513069,10513079,10513089,10511096,10512092,10520092,10522101,
																	10523101,10511097,10512093,10520093,10522102,10523102,10511098,10512094,10520094,10522103,
																	10523103,10511099,10512095,10520095,10522104,10523104,
																	--H° Khäi, 2008. 9. 18. C¤p 90 ðã ngoài (hàm 90) cuµc s¯ng kÛ nång sän xu¤t nhçn, Hµ Phù, kiên m· ra khoan cñc hÕn
																	10215020,10222020,10223020,10222035,10222036,10223035,10223036,
																	--H° Khäi, 2008. 11. 11. C¤p 90 ðã ngoài (hàm 90) thü công trang b¸ m· ra khoan cñc hÕn (hài, ðai lßng, Hµ Uy­n, cái bao tay, mû giáp, vû khí, hµ giáp, vòng c±)
																	10200019,10200020,10201019,10201020,10202019,10202020,10203019,10203020,10204019,10204020,
																	10205019,10205020,10210020,10210040,10210060,10213020,10213040,10213060,10212020,10212040,
																	10212060,10211020,10211040,10211060,10214020,10221020,10220020,
																	--zchw, 2008 -11-17  TT: 41140 90 môn phái bµ, C¤p 92 th¥n khí m· ra ð® tÑ kh±ng
																	10510008,10510038,10510068,
																	10511018,10511028,10511048,10511058,10511078,10511088,10512008,10512038,
																	10512068,10513008,10513018,10513028,10513038,10513048,10513058,10513068,
																	10513078,10513088,10514028,10514058,10514088,10520018,10520028,10520048,
																	10520058,10520078,10520088,10521028,10521058,10521088,10522018,10522048,
																	10522078,10552008,10552038,10552068,10553008,10553018,10553038,10553048,
																	10553068,10553078,
																	--zchw 2008 -11-26 TT: 41771
																	10410026, 10410027, 10410034, 10410035, 10423025, 10423026,
																	--houzhifang 2008-12-22: dark
																	10150001,10150002,
																	10300005,10302005,10304005,10305005,
																	--likun 2009-8-18
																	10300103,10300104,10300105,10300106,10300107,10300108,10300109,10300110,10300111,10301103,
																	10301104,10301105,10301106,10301107,10301108,10301109,10301110,10301111,10301203,10301204,
																	10301205,10301206,10301207,10301208,10301209,10301210,10301211,10302103,10302104,10302105,
																	10302106,10302107,10302108,10302109,10302110,10302111,10303103,10303104,10303105,10303106,
																	10303107,10303108,10303109,10303110,10303111,10303203,10303204,10303205,10303206,10303207,
																	10303208,10303209,10303210,10303211,10304103,10304104,10304105,10304106,10304107,10304108,
																	10304109,10304110,10304111,10305103,10305104,10305105,10305106,10305107,10305108,10305109,
																	10305110,10305111,10305203,10305204,10305205,10305206,10305207,10305208,10305209,10305210,
																	10305211,
									--likun 2009-8-26
									10300007,	--?????	96
									10301001,	--?????	96
									10301199,	--?????	96
									10302007,	--?????	96
									10302009,	--?????	96
									10303001,	--?????	96
									10304007,	--?????	96
									10304009,	--?????	96
									10305007,	--?????	96
									10305009,	--?????	96
									--zhanglei 2009-9-4
									10156001, --??????
									10156002, --??????
									--buµc ð¸nh võ h°n
									10156003,
									10156004,
									--dß¾i Vi cô tô Tân trang b¸
									10510118,	10510119,	10511119,	10512118,	10512119,	10513118,10513119,
                  10514109, 10515109, 10521109,	10522109,	10523109, 10552118,10410151,
                   --Mµ Dung th¥n khí
                  10302011,10302200,10302201,10302202,10302203,10302204,10302205,
									10302206,10302207,10302208,10302209,10302210,10302211,
									--Vînh H¢ng Toàn Gi¾i, C¤p 90 c§p ðã ngoài khai phá khoan cñc hÕn
									10422128,10422129,10422130,10422131,10422132,10422136,10422137,10422138,10422139,10422140,
									--Trùng Lâu tri®u  Trùng Lâu v«  guochenshu 2010-09-17  Trùng Lâu phän
									10422155,10423064,10420091,
									--(84235, 84236, 84237 cùng nhau ð® trình) [m²i Chu 10 Tân] C¤p 90 t¯ng liêu trang b¸ khai 4kh±ng · k¸ch bän g¯c sØa chæa
									10421941,10421942,10421943,10421944,10421951,10421952,10421953,10421954,10421961,10421962,10421963,10421964,
									10415941,10415942,10415943,10415944,10415951,10415952,10415953,10415954,10415961,10415962,10415963,10415964,
									10414941,10414942,10414943,10414944,10414951,10414952,10414953,10414954,10414961,10414962,10414963,10414964,
									--quyan Trùng Lâu Li®m, thñc Trùng Lâu Li®m  2010. 11. 29
									--lilianhuan Tân tång không buµc ð¸nh ðích thñc Trùng Lâu Li®m
									10420088,10420089,10420090,10420093,
									-- -_-! ! ! ! kaibin for tång thêm ít th¤t s½n 96 sáo trang khä khoan
									10510124,10510125,10510126,10510127,10511124,10511125,10511126,10511127,10512124,10512125,10512126,10512127,
									10522124,10522125,10522126,10522127,10523124,10523125,10523126,10523127,
									10157001,10157002, --??
									10422160,--????
									10415055,10415056, --modify by kaibin for ?????
									10423076,10423077, --?????????
									10511138,10513138,10520138,10514149,10515149,			--????90+??
									10521149,10522149,10523149,10522138,10523138,			----????90+??
									10206023,10206024,10206025,10206026,10206027,10206028,10206029,10206030,10406006,10306004,10306005, --????
									10306006,10306007,10306008,10306009,10306010,10306011,10306012,10306013,10306014,10306015,10306016,10306017,10306018,	--????
									10306019,10306020,10306021,10306022,10306023,10306024,10306025,10306026,10306027,10306028,10306029,10306030,10306031,	--????
									10306032,10306033,10306034,10306035,10306036,10306037,10306038,10306039,10306040,10306041,					--????
									10510139,10511139,10512139,10513139,		--??100??
									--kk Tân Trùng Lâu
									10410149,10410150,10410151,10410152,
									10411101,10411102,10411103,10411104,
									10412097,10412098,10412099,10412100,
									10413102,10413103,10413104,10413105,
									10414055,10414056,10414057,10414058,
									10421092,10421093,10421094,10421095,
									10511148,10513148,10520148,10514169,10515169,			--????90+??
									10521169,10522169,10523169,10522158,10523158,			----????90+??
									10207023,10207024,10207025,10207026,10207027,10207028,10207029,10207030,10407006,10307004,10307005, --????
									10307006,10307007,10307008,10307009,10307010,10307011,10307012,10307013,10307014,10307015,10307016,10307017,10307018,	--????
									10307019,10307020,10307021,10307022,10307023,10307024,10307025,10307026,10307027,10307028,10307029,10307030,10307031,	--????
									10307032,10307033,10307034,10307035,10307036,10307037,10307038,10307039,10307040,10307041,					--????
									10510149,10511149,10512149,10513149,		--??100??
									10511153,10513152,10520152,10522173,10523173,		--???
									10514174,10515174,10521174,10522175,10523175,			----?????90+??
									10208023,10208024,10208025,10208026,10208027,10208028,10208029,10208030,10408006,10308004,10308005, --?????
									10308006,10308007,10308008,10308009,10308010,10308011,10308012,10308013,10308014,10308015,10308016,10308017,10308018,	--?????
									10308019,10308020,10308021,10308022,10308023,10308024,10308025,10308026,10308027,10308028,10308029,10308030,10308031,	--?????
									10308032,10308033,10308034,10308035,10308036,10308037,10308038,10308039,10308040,10308041,					--?????
									10510153,10511154,10512153,10513153,		--???100??
									10511158,10513156,10520156,10522179,10523179,		--menpai14
									10514179,10515179,10521179,10522181,10523181,
									10216023,10216024,10216025,10216026,10216027,10216028,10216029,10216030,10416006,10316004,10316005,
									10316006,10316007,10316008,10316009,10316010,10316011,10316012,10316013,10316014,10316015,10316016,10316017,10316018,
									10316019,10316020,10316021,10316022,10316023,10316024,10316025,10316026,10316027,10316028,10316029,10316030,10316031,
									10316032,10316033,10316034,10316035,10316036,10316037,10316038,10316039,10316040,10316041,
									10510157,10511159,10512157,10513157,
									10511163,10513160,10522185,10520160,10523185,		--menpai15
									10514184,10515184,10521184,10522187,10523187,
									10217023,10217024,10217025,10217026,10217027,10217028,10217029,10217030,10417006,10317004,10317005,
									10317006,10317007,10317008,10317009,10317010,10317011,10317012,10317013,10317014,10317015,10317016,10317017,10317018,
									10317019,10317020,10317021,10317022,10317023,10317024,10317025,10317026,10317027,10317028,10317029,10317030,10317031,
									10317032,10317033,10317034,10317035,10317036,10317037,10317038,10317039,10317040,10317041,
									10510161,10511164,10512161,10513161,
		}
local g_EquipBaoshiChange_Stiletto_four_80_ID = {
	10200018,10201018,10202018,10203018,10204018,10205018,10210018,10210038,10210058,10211018,
	10211038,10211058,10212018,10212038,10212058,10213018,10213038,10213058,10214018,10215018,
	10220019,10221019,10222019,10222033,10222034,10223019,10223033,10223034,10300004,10300006,
	10301000,10301198,10302004,10302006,10302008,10302010,10303000,10304004,10304006,10304008,
	10305004,10305006,10305008,10410025,10410033,10414841,10414842,10414843,10414844,10414851,
	10414852,10414853,10414854,10414861,10414862,10414863,10414864,10415841,10415842,10415843,
	10415844,10415851,10415852,10415853,10415854,10415861,10415862,10415863,10415864,10421841,
	10421842,10421843,10421844,10421851,10421852,10421853,10421854,10421861,10421862,10421863,
	10421864,10510017,10510047,10510077,10511007,10511037,10511067,10511117,10512017,10512047,
	10512077,10514007,10514017,10514037,10514047,10514067,10514077,10514117,10515027,10515057,
	10515087,10520027,10520057,10520087,10521007,10521017,10521027,10521037,10521047,10521057,
	10521067,10521077,10521087,10521117,10522007,10522037,10522067,10522117,10523017,10523047,
	10523077,10552027,10552057,10552087,10553007,10553027,10553037,10553057,10553067,10553087,
	10553117,10400075,10402075,10404072,10405071,10412081,10412083,10413084,10413086,10422122,
	10422124,10423047,10423049,10510092,10510093,10510094,10510095,10511094,10511095,10512090,
	10512091,10514101,10514102,10514103,10514104,10522099,10522100,10523099,10523100,10510120,
	10510121,10510122,10510123,10511120,10511121,10511122,10511123,10512120,10512121,10512122,
	10512123,10522120,10522121,10522122,10522123,10523120,10523121,10523122,10523123,
	10510137,10512137,10514137,10521137,10523137,		--??????
	10510147,10512147,10514157,10521157,10523157,		--??????
	10510152,10512152,10514172,10521172,10523172,		--???????
	10510156,10512156,10514177,10521177,10523178,		--menpai14
	10510160,10512160,10514182,10521182,10523184,
	}
--- trang b¸ hay không có th¬ ðánh ð® tÑ kh±ng
function EquipBaoshiChange_Can_Stiletto_Four( itemTableIndex, isDark, isHXY )
    if( isDark == 1) then
        return 1
		end
		
		if( isHXY == 1) then
        return 1
		end

    --- 90+ trang b¸
    for i, v in g_EquipBaoshiChange_Stiletto_four_ID do
		if itemTableIndex == v then
            return 1
		end
	end
    --- 80~ C¤p 89 trang b¸
	for i, v in g_EquipBaoshiChange_Stiletto_four_80_ID do
	    if itemTableIndex == v then
	        return 1
	    end
	end
	
	-- t¤t cä th¥n khí ð«u có th¬ ðánh b¯n kh±ng  by lishilong 2016-8-23
	if itemTableIndex >= EQUIP_SHENQI_BEGIN and itemTableIndex <= EQUIP_SHENQI_END then
		return 1
	end
	
	--tôn môn tín v§t ð«u khä 4kh±ng
	if DataPool:Lua_GetEquipPointByIndex(itemTableIndex) == 23 then
		return 1
	end

	return 0
end

function EquipBaoshiChange_BeginCareObject( objCaredId )
	this:CareObject( objCaredId, 1, "EquipBaoshiChange");
end
function EquipBaoshiChange_StopCareObject( objCaredId )
	this:CareObject( objCaredId, 0, "EquipBaoshiChange");
end

--- cån cÑ v§t ph¦m danh sách hào ðªn nh§n ðßþc v§t ph¦m loÕi hình
function EquipBaoshiChange_GetGemTypeByIndex( itemTblIdx )
    if itemTblIdx == nil or itemTblIdx <= 0 then
        return -1
    end

    local tmpValue = math.mod( itemTblIdx, 100000 )
    local itemType = math.floor( tmpValue / 1000 )
    return itemType
end

function EquipBaoshiChange_Can_SwitchGem( curSel )
    local conPos     = g_EquipBaoshiChange_Equip_TypeList[curSel].gemConIndex
    local equipPoint = g_EquipBaoshiChange_Equip_TypeList[curSel].equipIndex

    --- nh§n ðßþc trang b¸ thßþng bäo thÕch
    local equipTypeList = {}
    if g_EquipBaoshiChange_Equip_Info.isEquiped <= 0 then
        return 1    --- ????
    end
    for i = 1, 4 do
        equipTypeList[i] = g_EquipBaoshiChange_Equip_Info.gemInfo[i].gemType
    end

    --- tiªp theo nh§n ðßþc trang b¸ v¸ thßþng bäo thÕch loÕi hình
    local gemConTypeList  = { }
    local bHaveGemCon     = 0       --- ?????????
    for i = 1, 4 do
        gemConTypeList[i] = g_EquipBaoshiChange_Container_Info[i].gemType
        if gemConTypeList[i] > 0 then
            bHaveGemCon       = 1
        end
    end
    if bHaveGemCon == 0 then
        return 2
    end

    --- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
    for i = 1, 4 do
        --- nªu trang b¸ v¸ thßþng có bäo thÕch
        if gemConTypeList[i] > 0 then
            -- phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
            if equipTypeList[i] <= 0 then
                return 3
            end
            equipTypeList[i] = gemConTypeList[i]
        end
    end

    --- phán ðoán trao ð±i sau, trß¾c m£t trang b¸ ti«n ba kh±ng hay không s¨ xu¤t hi®n ð°ng loÕi hình bäo thÕch
    if equipTypeList[1] > 0 then
        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[1] == equipTypeList[3] ) then
            return 4
        end
    end

    if equipTypeList[2] > 0 then
        if ( equipTypeList[1] == equipTypeList[2] ) or ( equipTypeList[2] == equipTypeList[3] ) then
            return 4
        end
    end

    if equipTypeList[3] > 0 then
        if ( equipTypeList[1] == equipTypeList[3] ) or ( equipTypeList[2] == equipTypeList[3] ) then
            return 4
        end
    end

    return 0
end


--- tin tÑc nêu lên khu vñc bi¬u hi®n
function EquipBaoshiChange_UpdateHints( typeListIndex )
    local ret = EquipBaoshiChange_Can_SwitchGem( typeListIndex )
    if ret == 1 then
        EquipBaoshiChange_tishi : SetText( "#{WBSS_120727_15}" )      --- ??????????????????????
    elseif ret == 2 then --- ?????
        EquipBaoshiChange_tishi : SetText( "#{WBSS_120727_98}" )      --- ??????????????????????
    elseif ret == 3 then
        EquipBaoshiChange_tishi : SetText( "#{WBSS_120727_17}" )      --- ??????????????????????????
    elseif ret == 4 then
        EquipBaoshiChange_tishi : SetText( "#{WBSS_120727_18}" )      --- ??????????????????????????????
    elseif ret == 0 then
        EquipBaoshiChange_tishi : SetText( "#{WBSS_120727_19}" )      --- ?????????????????
    else
        EquipBaoshiChange_tishi : SetText( "" )
    end
end

function EquipBaoshiChange_GetTypeListIndex( )
    --- nh§n ðßþc · TypeListbên trong hß¾ng dçn tra cÑu
    local typeListIndex = 1
    for i = 1, table.getn( g_EquipBaoshiChange_Equip_TypeList ) do
        if g_EquipBaoshiChange_Equip_TypeList[i].equipIndex == g_EquipBaoshiChange_Equip_Info.equipPoint then
            typeListIndex = i
            break
        end
    end
    return typeListIndex
end

function EquipBaoshiChange_OpenFreshManGuide( )
    local fX, fY = this:GetChildOffset("EquipBaoshiChange_Special_Button9")
    fX = fX + EquipBaoshiChange_Special_Button9:GetProperty("AbsoluteWidth")  / 2
    fY = fY + EquipBaoshiChange_Special_Button9:GetProperty("AbsoluteHeight") / 2
    OpenFreshManGuide( 1, 37, fX, fY, "EquipBaoshiChange", "northeast" )
end

function EquipBaoshiChange_OnMoved()
    if "EquipBaoshiChange" == GetFreshManGuideOwner() then --????show????ui?????,?????
        OpenFreshManGuide(2, -1, -1, -1)
    end
end
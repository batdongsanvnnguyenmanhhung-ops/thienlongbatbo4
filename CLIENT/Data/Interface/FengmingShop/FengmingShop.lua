-- phßþng minh cØa hàng  
-- Thiên hoang cØa hàng  phân trang 4
-- local g_FengmingShop_Frame_UnifiedXPosition
-- local g_FengmingShop_Frame_UnifiedYPosition 
local g_FengmingShop_listitem ={}
local g_FengmingShop_listctrl = {}
local g_FengmingShop_tabctrl = {}
local g_FengmingShop_Type = 0
local g_FengmingShop_CurPage = 1
local g_FengmingShop_TargetId = -1
local g_FengmingShop_PerPageCount = 15
local g_FengmingShop_isLFOwner = 0
local g_FengmingShop_isAnyOwner = 0

local CheckBuyMult = 0
function FengmingShop_PreLoad()
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("ADJEST_UI_POS",false) 
	this:RegisterEvent("UPDATE_FENGMINGSHOP",true)
	this:RegisterEvent("UPDATE_FENGMINGSHOP_DAIBI",false)
	this:RegisterEvent("UPDATE_YUANBAO",false);
end

function FengmingShop_OnLoad() 
	-- g_FengmingShop_Frame_UnifiedXPosition = FengmingShop_Frame:GetProperty("UnifiedXPosition") 
	-- g_FengmingShop_Frame_UnifiedYPosition = FengmingShop_Frame:GetProperty("UnifiedYPosition")

	local curWorldBank_UIPos = Variable:GetVariable("WorldBank_UIPos")
	if( curWorldBank_UIPos ~= nil) then
        FengmingShop_Frame : SetProperty("UnifiedPosition", curWorldBank_UIPos )
    else
        Variable : SetVariable("WorldBank_UIPos", FengmingShop_Frame : GetProperty("UnifiedPosition"), 1)
	end

	g_FengmingShop_listctrl = {
	[1]={frame=FengmingShop_Item1Frame, action=FengmingShop_Item1, mask=FengmingShop_Item1_Mask, numtext=FengmingShop_Item1_BuyLimitNum,
			 nametext=FengmingShop_Item1Text, limitbk=FengmingShop_Item1_BuyLimitNumBK, limitimg=FengmingShop_Item1Info_Limit, needdaibi=FengmingShop_Item1Info_Dynamic},
	[2]={frame=FengmingShop_Item2Frame, action=FengmingShop_Item2, mask=FengmingShop_Item2_Mask, numtext=FengmingShop_Item2_BuyLimitNum,
			 nametext=FengmingShop_Item2Text, limitbk=FengmingShop_Item2_BuyLimitNumBK, limitimg=FengmingShop_Item2Info_Limit, needdaibi=FengmingShop_Item2Info_Dynamic},
	[3]={frame=FengmingShop_Item3Frame, action=FengmingShop_Item3, mask=FengmingShop_Item3_Mask, numtext=FengmingShop_Item3_BuyLimitNum,
			 nametext=FengmingShop_Item3Text, limitbk=FengmingShop_Item3_BuyLimitNumBK, limitimg=FengmingShop_Item3Info_Limit, needdaibi=FengmingShop_Item3Info_Dynamic},
	[4]={frame=FengmingShop_Item4Frame, action=FengmingShop_Item4, mask=FengmingShop_Item4_Mask, numtext=FengmingShop_Item4_BuyLimitNum,
			 nametext=FengmingShop_Item4Text, limitbk=FengmingShop_Item4_BuyLimitNumBK, limitimg=FengmingShop_Item4Info_Limit, needdaibi=FengmingShop_Item4Info_Dynamic},
	[5]={frame=FengmingShop_Item5Frame, action=FengmingShop_Item5, mask=FengmingShop_Item5_Mask, numtext=FengmingShop_Item5_BuyLimitNum,
			 nametext=FengmingShop_Item5Text, limitbk=FengmingShop_Item5_BuyLimitNumBK, limitimg=FengmingShop_Item5Info_Limit, needdaibi=FengmingShop_Item5Info_Dynamic},
	[6]={frame=FengmingShop_Item6Frame, action=FengmingShop_Item6, mask=FengmingShop_Item6_Mask, numtext=FengmingShop_Item6_BuyLimitNum,
			 nametext=FengmingShop_Item6Text, limitbk=FengmingShop_Item6_BuyLimitNumBK, limitimg=FengmingShop_Item6Info_Limit, needdaibi=FengmingShop_Item6Info_Dynamic},
	[7]={frame=FengmingShop_Item7Frame, action=FengmingShop_Item7, mask=FengmingShop_Item7_Mask, numtext=FengmingShop_Item7_BuyLimitNum,
			 nametext=FengmingShop_Item7Text, limitbk=FengmingShop_Item7_BuyLimitNumBK, limitimg=FengmingShop_Item7Info_Limit, needdaibi=FengmingShop_Item7Info_Dynamic},
	[8]={frame=FengmingShop_Item8Frame, action=FengmingShop_Item8, mask=FengmingShop_Item8_Mask, numtext=FengmingShop_Item8_BuyLimitNum,
			 nametext=FengmingShop_Item8Text, limitbk=FengmingShop_Item8_BuyLimitNumBK, limitimg=FengmingShop_Item8Info_Limit, needdaibi=FengmingShop_Item8Info_Dynamic},
	[9]={frame=FengmingShop_Item9Frame, action=FengmingShop_Item9, mask=FengmingShop_Item9_Mask, numtext=FengmingShop_Item9_BuyLimitNum,
			 nametext=FengmingShop_Item9Text, limitbk=FengmingShop_Item9_BuyLimitNumBK, limitimg=FengmingShop_Item9Info_Limit, needdaibi=FengmingShop_Item9Info_Dynamic},
	[10]={frame=FengmingShop_Item10Frame, action=FengmingShop_Item10, mask=FengmingShop_Item10_Mask, numtext=FengmingShop_Item10_BuyLimitNum,
			 nametext=FengmingShop_Item10Text, limitbk=FengmingShop_Item10_BuyLimitNumBK, limitimg=FengmingShop_Item10Info_Limit, needdaibi=FengmingShop_Item10Info_Dynamic},
	[11]={frame=FengmingShop_Item11Frame, action=FengmingShop_Item11, mask=FengmingShop_Item11_Mask, numtext=FengmingShop_Item11_BuyLimitNum,
			 nametext=FengmingShop_Item11Text, limitbk=FengmingShop_Item11_BuyLimitNumBK, limitimg=FengmingShop_Item11Info_Limit, needdaibi=FengmingShop_Item11Info_Dynamic},
	[12]={frame=FengmingShop_Item12Frame, action=FengmingShop_Item12, mask=FengmingShop_Item12_Mask, numtext=FengmingShop_Item12_BuyLimitNum,
			 nametext=FengmingShop_Item12Text, limitbk=FengmingShop_Item12_BuyLimitNumBK, limitimg=FengmingShop_Item12Info_Limit, needdaibi=FengmingShop_Item12Info_Dynamic},
	[13]={frame=FengmingShop_Item13Frame, action=FengmingShop_Item13, mask=FengmingShop_Item13_Mask, numtext=FengmingShop_Item13_BuyLimitNum,
			 nametext=FengmingShop_Item13Text, limitbk=FengmingShop_Item13_BuyLimitNumBK, limitimg=FengmingShop_Item13Info_Limit, needdaibi=FengmingShop_Item13Info_Dynamic},
	[14]={frame=FengmingShop_Item14Frame, action=FengmingShop_Item14, mask=FengmingShop_Item14_Mask, numtext=FengmingShop_Item14_BuyLimitNum,
			 nametext=FengmingShop_Item14Text, limitbk=FengmingShop_Item14_BuyLimitNumBK, limitimg=FengmingShop_Item14Info_Limit, needdaibi=FengmingShop_Item14Info_Dynamic},
	[15]={frame=FengmingShop_Item15Frame, action=FengmingShop_Item15, mask=FengmingShop_Item15_Mask, numtext=FengmingShop_Item15_BuyLimitNum,
			 nametext=FengmingShop_Item15Text, limitbk=FengmingShop_Item15_BuyLimitNumBK, limitimg=FengmingShop_Item15Info_Limit, needdaibi=FengmingShop_Item15Info_Dynamic},
	}
	g_FengmingShop_tabctrl = {
		[0]=FengmingShop_But1, 
		[1]=FengmingShop_But2,
		[2]=FengmingShop_But3,
	}
end
 
--=========
-- Event
--=========
---   !!!reloadscript =FengmingShop
function FengmingShop_OnEvent(event) 
	if event == "UI_COMMAND" and tonumber(arg0) == 202509092 then  
		local inputtype = tonumber(arg1) 
		if inputtype < 0 or inputtype > 2 then
			return
		end
		g_FengmingShop_Type = inputtype
		-- g_FengmingShop_TargetId = tonumber(arg1) 
		g_FengmingShop_isLFOwner = 0
		g_FengmingShop_isAnyOwner = 0

		-- local objCared = DataPool : GetNPCIDByServerID(g_FengmingShop_TargetId)
		-- this:CareObject(objCared, 1, "FengmingShop");
		g_FengmingShop_tabctrl[g_FengmingShop_Type]:SetCheck(1)
		FengmingShop_Open()
		this:Show()
	elseif event == "UI_COMMAND" and tonumber(arg0) == 202509093 then
		g_FengmingShop_Type = 0
		g_FengmingShop_isLFOwner = 0
		g_FengmingShop_isAnyOwner = 0

		-- local objCared = DataPool : GetNPCIDByServerID(g_FengmingShop_TargetId)
		-- this:CareObject(objCared, 1, "FengmingShop");
		g_FengmingShop_tabctrl[g_FengmingShop_Type]:SetCheck(1)
		FengmingShop_Open()
		this:Show()
	elseif event == "UPDATE_FENGMINGSHOP_DAIBI" then
		local curDaibiTotal = DataPool:GetPlayerMission_DataRound(337)
		local infostr = ScriptGlobal_Format("#{FMSD_220705_21}", curDaibiTotal)
		FengmingShop_Currency1:SetText(infostr)
	elseif event == "UPDATE_YUANBAO" then
		local curYB = Player:GetData("YUANBAO")
		local infostr1 = ScriptGlobal_Format("#{FMSD_220705_55}", curYB)
		FengmingShop_Currency2:SetText(infostr1)
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		FengmingShop_On_ResetPos()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		FengmingShop_Close()
	elseif event == "ADJEST_UI_POS" then
    FengmingShop_On_ResetPos() 	
	end

end
 
--=========
-- trùng trí
--=========
function FengmingShop_On_ResetPos()

	-- FengmingShop_Frame:SetProperty("UnifiedXPosition", g_FengmingShop_Frame_UnifiedXPosition)
	-- FengmingShop_Frame:SetProperty("UnifiedYPosition", g_FengmingShop_Frame_UnifiedYPosition)

	local curWorldBank_UIPos = Variable:GetVariable("WorldBank_UIPos")
	if( curWorldBank_UIPos ~= nil) then
        FengmingShop_Frame : SetProperty("UnifiedPosition", curWorldBank_UIPos )
	end

end

function FengmingShop_OnHiden()
    FengmingShop_Close()
end
--=========
-- ðóng cØa
--=========
function FengmingShop_Close()
	CloseWindow( "FengmingShop_MBuy", true );
	this:Hide()
end

--=========
-- Tá Khai
--=========
function FengmingShop_Open()

	-- t±ng m£t biên kh¯ng chª
    -- ðóng cØa m£t khác t¤t cä m£t biên t±  trang ký cao lßþng
	FengmingShop_CloseSameGroupWindow()
	
	local curDaibiTotal = DataPool:GetPlayerMission_DataRound(337)

	local infostr = ScriptGlobal_Format("#{FMSD_220705_21}", curDaibiTotal)
	FengmingShop_Currency1:SetText(infostr)
	
	local curYB = Player:GetData("YUANBAO")
	local infostr1 = ScriptGlobal_Format("#{FMSD_220705_55}", curYB)
	FengmingShop_Currency2:SetText(infostr1)

	for i=1,g_FengmingShop_PerPageCount do
		g_FengmingShop_listctrl[i].frame:Hide()
	end

	local tblinfo= DataPool:GetFengMingShopData(g_FengmingShop_Type)
	if tblinfo == 0 then
		PushDebugMessage("error")
		return
    end 
    for i = 1, tblinfo do
		local itemid 	    = DataPool:GetFengMingShop(g_FengmingShop_Type,i,"itemid")
		local itemnum 	    = DataPool:GetFengMingShop(g_FengmingShop_Type,i,"itemnum")
		local itemname     = 0
		local daibitype = g_FengmingShop_Type
		local price      = DataPool:GetFengMingShop(g_FengmingShop_Type,i,"limitweek")
		local limitweek     = 0
		local limitweek_self= 0
		local limitpermanent      = 0
		local limitpermanent_self = 0
	
		g_FengmingShop_listctrl[i].frame:Show()
	
		--PushDebugMessage("limitday = "..limitday.."  limitweek = "..limitweek.."limitmonth = "..limitmonth.."limitpermanent = "..limitpermanent)	
        --PushDebugMessage("limitday_self = "..limitday_self.."  limitweek_self = "..limitweek_self.."limitmonth_self = "..limitmonth_self.."limitpermanent_self = "..limitpermanent_self)	
		if limitweek > 0 then
			g_FengmingShop_listctrl[i].limitbk:Show()
			g_FengmingShop_listctrl[i].limitimg:SetProperty("Image", "set:ActivitySchedule image:ActivitySchedule_ShopTips_Week")
			g_FengmingShop_listctrl[i].numtext:SetText(limitweek_self)
			if limitweek_self ~= 0 then
				g_FengmingShop_listctrl[i].limitbk:Show()
				g_FengmingShop_listctrl[i].mask:Hide()
			else
				g_FengmingShop_listctrl[i].limitbk:Hide()
				g_FengmingShop_listctrl[i].mask:Show()
			end
		elseif limitpermanent > 0 then
			g_FengmingShop_listctrl[i].limitbk:Show()
			g_FengmingShop_listctrl[i].limitimg:SetProperty("Image", "set:ActivitySchedule image:ActivitySchedule_ShopTips_Forever")
			g_FengmingShop_listctrl[i].numtext:SetText(limitpermanent_self)
			if limitpermanent_self ~= 0 then
				g_FengmingShop_listctrl[i].limitbk:Show()
				g_FengmingShop_listctrl[i].mask:Hide()
			else
				g_FengmingShop_listctrl[i].limitbk:Hide()
				g_FengmingShop_listctrl[i].mask:Show()
			end
		else
			g_FengmingShop_listctrl[i].limitbk:Hide()
			g_FengmingShop_listctrl[i].limitimg:SetProperty("Image", "")
			g_FengmingShop_listctrl[i].mask:Hide()
		end
		-- ðÕo cø tri¬n lãm khu vñc
		
    local theAction = DataPool:CreateBindActionItemForShow(itemid, itemnum)
 --   local theAction = DataPool:CreateBindActionItemForShowWithMaxNum(itemid,itemnum,countLeft)
    if theAction:GetID() ~= 0 then
			g_FengmingShop_listctrl[i].action:SetActionItem(theAction:GetID())
		end
		g_FengmingShop_listctrl[i].nametext:SetText(DataPool:Lua_GetItemNameByIndex(itemid)) 
		if daibitype == 1 or daibitype == 0 then
			g_FengmingShop_listctrl[i].needdaibi:SetText(ScriptGlobal_Format("#{FMSD_220705_20}",price))
		elseif daibitype == 2 then
			g_FengmingShop_listctrl[i].needdaibi:SetText(ScriptGlobal_Format("#{FMSD_220705_58}",price))
		end
	end

--  if g_FengmingShop_CurPage == 1 then
--      FengmingShop_UpPage:Disable()
--  else
--      FengmingShop_UpPage:Enable()
--  end
--	local nTotalCount = NpcShop:GetFengMingShopTotalCount(g_FengmingShop_Type)
--  if g_FengmingShop_CurPage*g_FengmingShop_PerPageCount >= nTotalCount then
--      FengmingShop_DownPage:Disable()
--  else
--      FengmingShop_DownPage:Enable()
--  end
--
--  local npagecount = 0
--  if nTotalCount <= g_FengmingShop_PerPageCount then
--      npagecount = 1
--  elseif math.mod(nTotalCount, g_FengmingShop_PerPageCount) == 0  then
--      npagecount = math.floor(nTotalCount/g_FengmingShop_PerPageCount)
--  else
--      npagecount = math.floor(nTotalCount/g_FengmingShop_PerPageCount) + 1
--  end
--  FengmingShop_CurrentlyPage:SetText( ScriptGlobal_Format("#{FMSD_220705_24}",g_FengmingShop_CurPage, npagecount) )		
end

function FengmingShop_Clicked(index)
    -- phán ðoán hay không Vi an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	--phán ðoán ði®n thoÕi m§t bäo cùng nh¸ c¤p m§t mã bäo hµ
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	local nLevel = Player:GetLevel();
	if nLevel < 85  then        
		PushDebugMessage("#{FMSD_220705_26}")
		return
	end
	--khoa Chu trung  phøc vø khí ki¬m tra ðo lß¶ng
	local tblinfo= DataPool:GetFengMingShopData(g_FengmingShop_Type)
	
	if tblinfo  == 0 then
		PushDebugMessage("error")
		return
	end 
	local itemid 	    = DataPool:GetFengMingShop(g_FengmingShop_Type,index,"itemid")
	local itemnum 	    = DataPool:GetFengMingShop(g_FengmingShop_Type,index,"itemnum")
	local daibitype = 0
	local price     = DataPool:GetFengMingShop(g_FengmingShop_Type,index,"limitweek")
	local limitweek     = 0
	local limitweek_self= 0
	local limitpermanent      = 0
	local limitpermanent_self = 0

	if  (limitweek > 0 and limitweek_self <= 0) or (limitpermanent > 0 and limitpermanent_self  <= 0) then
		PushDebugMessage("#{FMSD_220705_46}")
		return
	end
	if daibitype == 1 then
		if itemid == 38007006 and g_FengmingShop_isAnyOwner == 0 then
			PushDebugMessage("#{FMSD_220705_43}")
			return
		end
		if itemid == 38005074 or itemid == 38007007 then
			if g_FengmingShop_isLFOwner == 0 then
				PushDebugMessage("#{FMSD_220705_44}")
				return
			end
		end
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "FengMingShop" ); 	    -- ???
		Set_XSCRIPT_ScriptID( 888393 );						-- ????
		Set_XSCRIPT_Parameter( 0,g_FengmingShop_Type );	
        Set_XSCRIPT_Parameter( 1,index);	
		Set_XSCRIPT_ParamCount( 2 );						-- ????
	Send_XSCRIPT()
  	PushEvent("OPEN_FENGMINGSHOP_BUY",g_FengmingShop_TargetId, g_FengmingShop_Type, g_FengmingShop_CurPage, index )

end 

--function FengmingShop_PageDown()
--	if g_FengmingShop_CurPage*g_FengmingShop_PerPageCount < NpcShop:GetFengMingShopTotalCount(g_FengmingShop_Type) then
--		g_FengmingShop_CurPage = g_FengmingShop_CurPage + 1
--		FengmingShop_Open()
--		if ( IsWindowShow( "FengmingShop_MBuy" ) ) then
--			CloseWindow( "FengmingShop_MBuy", true );
--		end
--	end
--end
--
--
--function FengmingShop_PageUp()
--	if g_FengmingShop_CurPage > 1 then
--		g_FengmingShop_CurPage = g_FengmingShop_CurPage - 1
--		FengmingShop_Open()
--		if ( IsWindowShow( "FengmingShop_MBuy" ) ) then
--			CloseWindow( "FengmingShop_MBuy", true );
--		end
--	end
--end

function FengmingShop_ChangeShowTab(idx)
	if g_FengmingShop_Type == idx and g_FengmingShop_CurPage == 1 then
		return
	end
	if ( IsWindowShow( "FengmingShop_MBuy" ) ) then
		CloseWindow( "FengmingShop_MBuy", true );
	end
	g_FengmingShop_Type = idx
	g_FengmingShop_CurPage = 1
	PushEvent("UI_COMMAND",202509092,idx)
end

function FengmingShop_PiliangClk()
	if ( IsWindowShow( "FengmingShop_MBuy" ) ) then
		CloseWindow( "FengmingShop_MBuy", true );
	end
	-- tiªn vào phê lßþng mua trÕng thái
	PrepearBuyMult()
end

-- Thiên hoang cØa hàng  phân trang 4

-- SHZJ_241220_04	Vân c¦m ði
-- SHZJ_241220_05	Hoa ng÷c t§p
-- SHZJ_241220_06	Tø hi®p ðß¶ng
-- SHZJ_241220_07	Thiên hoang cØa hàng
function FengmingShop_ChangeWorldBankPage(nPageIndex)

	FengmingShop_HuaYu     :   SetCheck(0)
	FengmingShop_TianHuang :   SetCheck(1)

	Variable : SetVariable("WorldBank_UIPos", FengmingShop_Frame : GetProperty("UnifiedPosition"), 1)

    if 1 == nPageIndex then
        PushEvent("UI_COMMAND",202509091)
        return
    end

    if 2 == nPageIndex then
        return
    end
end

function FengmingShop_CloseSameGroupWindow()

	FengmingShop_On_ResetPos()

    CloseWindow("ActivitySchedule_Shop2", true)
    CloseWindow("ActivitySchedule_Shop", true)
    CloseWindow("Fenzheng_Shop", true)
	-- CloseWindow("FengmingShop", true)
	CloseWindow("Xiake_Shop", true)
    
	FengmingShop_HuaYu     :   SetCheck(0)
	FengmingShop_TianHuang :   SetCheck(1)

end
--HerosReturns_Shop.lua
local g_HerosReturns_Shop_Frame_UnifiedPosition

local HerosReturns_Shop_BuyItem_Num = {}
local g_HerosReturns_Shop_ItemNumMax = 999

local g_HerosReturns_Shop_FenYe={};
local g_HerosReturns_Shop_RedPoint={};
local g_HerosReturns_Shop_RedPointState = {0,0,0,0}

local g_HerosReturns_IsHuiliu = 0

local g_HerosReturns_Shop_ActionButton = {}
local g_HerosReturns_Shop_ScrollBar = {}

local g_HerosReturns_Shop_Limit_MD = {}
local g_HerosReturns_Shop_Limit_Count = 0

local g_HerosReturns_Shop_LeftTime = 0;
local g_HerosReturns_Shop_HYDaibi = 0;
local g_HerosReturns_Shop_HlLevel = 0

local g_HerosReturns_Shop_HlLevelIamge={
	[1] = "#{HLYH_220613_50}",
	[2] = "#{HLYH_220613_51}",
	[3] = "#{HLYH_220613_52}",
}

--dñ thêm täi hàm s¯, có th¬ h½n næa chï có th¬ · trong này ðång kí k¸ch bän g¯c quan tâm chuy®n ki®n
function HerosReturns_Shop_PreLoad()
	this:RegisterEvent("UI_COMMAND");

	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")	--???????
end

--thêm täi cØa s± th¶i ði¬m thuyên chuy¬n hàm s¯, thêm täi cØa s± ði®u hát th¸nh hành dùng mµt l¥n
function HerosReturns_Shop_OnLoad()
	g_HerosReturns_Shop_Frame_UnifiedPosition = HerosReturns_Shop_FrameFull:GetProperty("UnifiedPosition")
	
	g_HerosReturns_Shop_FenYe[1] = HerosReturns_Shop_Buttontab01;
	g_HerosReturns_Shop_FenYe[2] = HerosReturns_Shop_Buttontab02;
	g_HerosReturns_Shop_FenYe[3] = HerosReturns_Shop_Buttontab03;
	g_HerosReturns_Shop_FenYe[4] = HerosReturns_Shop_Buttontab04;
	
	g_HerosReturns_Shop_RedPoint[1] = HerosReturns_Shop_Buttontab01_tips;
	g_HerosReturns_Shop_RedPoint[2] = HerosReturns_Shop_Buttontab02_tips;
	g_HerosReturns_Shop_RedPoint[3] = HerosReturns_Shop_Buttontab03_tips;
	g_HerosReturns_Shop_RedPoint[4] = HerosReturns_Shop_Buttontab04_tips;
	
end

--hß·ng Ñng sñ ki®n hàm s¯, ðß½ng ðång kí chuy®n ki®n phát sinh tình hình ð£c bi®t lúc ¤y thuyên chuy¬n hàm s¯
function HerosReturns_Shop_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0)== 80811003 ) then
		if(IsWindowShow("YuanbaoShop")) then
			CloseWindow("YuanbaoShop", true)
		end
		
		g_HerosReturns_Shop_LeftTime = Get_XParam_INT(1)
		g_HerosReturns_Shop_HYDaibi = Get_XParam_INT(2)
		g_HerosReturns_Shop_HlLevel = Get_XParam_INT(3)
			
		HerosReturns_Shop_Update()
		HerosReturns_Shop_UpdateDaibi()
		HerosReturns_Shop_On_SetLastPos();
		this:Show()
		
		return
		
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 80811006 and this:IsVisible() ) then
		HerosReturns_Shop_Close()
		
	elseif (event == "UI_COMMAND" and tonumber( arg0 ) == 80811005 and this:IsVisible()) then
		--ði¬m ðö
		g_HerosReturns_Shop_RedPointState[1] = Get_XParam_INT( 0 )
		g_HerosReturns_Shop_RedPointState[2] = Get_XParam_INT( 1 )
		g_HerosReturns_Shop_RedPointState[3] = Get_XParam_INT( 2 )
		g_HerosReturns_Shop_RedPointState[4] = Get_XParam_INT( 3 )
		HerosReturns_Shop_UpdateRedPoint()	
		
	elseif (event == "UI_COMMAND" and tonumber( arg0 ) == 80811031 and this:IsVisible()) then
		g_HerosReturns_Shop_Limit_Count = Get_XParam_INT_Count()
		for i = 1, g_HerosReturns_Shop_Limit_Count do
			g_HerosReturns_Shop_Limit_MD[i] = Get_XParam_INT(i-1)
		end	
		HerosReturns_Shop_UpdateItemLimit()	
		
	elseif (event == "UI_COMMAND" and tonumber( arg0 ) == 80811032 and this:IsVisible()) then
		g_HerosReturns_Shop_HYDaibi = Get_XParam_INT(0)
		HerosReturns_Shop_UpdateDaibi()

	elseif (event == "ADJEST_UI_POS" ) then
		HerosReturns_Shop_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		HerosReturns_Shop_Frame_On_ResetPos()
		
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		HerosReturns_Shop_Close()
	end
end

--=========================================================
--ð±i m¾i m£t biên
--=========================================================
function HerosReturns_Shop_Update()

	-- näy sinh cái m¾i cái nút trÕng thái
	g_HerosReturns_Shop_FenYe[1]:SetProperty("Selected", "False")
	g_HerosReturns_Shop_FenYe[2]:SetProperty("Selected", "False")
	g_HerosReturns_Shop_FenYe[3]:SetProperty("Selected", "True")
	g_HerosReturns_Shop_FenYe[4]:SetProperty("Selected", "False")
	
	-- näy sinh cái m¾i còn th×a th¶i gian  
	local nLeftTime = tonumber(g_HerosReturns_Shop_LeftTime);
	if nLeftTime > 0 then
		local nDay = math.floor(nLeftTime / (3600 * 24));
		local nHour = math.ceil( math.mod( nLeftTime, 3600*24)/ 3600 )
		
		if g_HerosReturns_Shop_HlLevel <= 0 then
			HerosReturns_ShopText2:SetText( ScriptGlobal_Format("#{HJHL_201224_29}", nDay, nHour) );
			HerosReturns_ShopText2:Show();
		else
			HerosReturns_Shop2Text2:SetText( ScriptGlobal_Format("#{HJHL_201224_29}", nDay, nHour) );
			HerosReturns_Shop2Text2:Show();
		end
	end
	
	for i = 1, table.getn(g_HerosReturns_Shop_ActionButton) do
		if g_HerosReturns_Shop_ActionButton[i] ~= nil then
			g_HerosReturns_Shop_ActionButton[i]:SetActionItem(-1)
			g_HerosReturns_Shop_ActionButton[i] = nil
		end
	end
	
	for i = 1, table.getn(g_HerosReturns_Shop_ScrollBar) do
		if g_HerosReturns_Shop_ScrollBar[i] ~= nil then
			g_HerosReturns_Shop_ScrollBar[i] = nil
		end
	end
	--DataPool:ClearActionItemForShow()	
	HerosReturns_Shop_Lace:Clear()
	
	local nCount = GetHerosReturnsShopItemCount()

	for i = 1, nCount do
		--thÑ nh¤t li®t
		local bar1 = HerosReturns_Shop_Lace:AddChild("HerosReturns_Shop_CoinAItem1")
		if not bar1 then
    	break
  	end
		local nIndex, nItemId, nItemShowId, nItemNum, nCredit, nLimit = GetHerosReturnsShopItem(i)
		if nIndex == nil or nItemShowId == nil then
			break;
		end
		local theAction = DataPool:CreateActionItemForShow(nItemShowId, nItemNum)
		if theAction:GetID() ~= 0 then
			local oActionBtn = bar1:GetSubItem("HerosReturns_Shop_CoinAItem1_Icon");
			if oActionBtn ~= nil then
				oActionBtn:SetActionItem( theAction:GetID() );
				g_HerosReturns_Shop_ActionButton[i] = oActionBtn
				oActionBtn:SetEvent( "Clicked", string.format("HerosReturns_Shop_ActionItem_Clicked(%d)", nIndex))
			end
		end
		bar1:GetSubItem("HerosReturns_Shop_CoinAItem1_Name"):SetText("#G"..theAction:GetName())
		bar1:GetSubItem("HerosReturns_Shop_CoinAItem1_Cost"):SetText(ScriptGlobal_Format("#{HJHL_201224_57}", nCredit))
		
		bar1:GetSubItem("HerosReturns_Shop_CoinAItem1_IconMark"):Hide()
		bar1:GetSubItem("HerosReturns_Shop_CoinAItem1_Num"):Hide()
		g_HerosReturns_Shop_ScrollBar[i] = bar1
	end
	
	-- hay không bi¬u hi®n trang ký
	if g_HerosReturns_Shop_HlLevel < 2 then
		HerosReturns_Shop_Buttontab04:Hide();
		HerosReturns_Shop_Buttontab04_tips:Hide();
		HerosReturns_Shop_ButtonLeft_Image5:Hide();
		HerosReturns_Shop_ButtonLeft_Image5_2:Show();
	else
		HerosReturns_Shop_Buttontab04:Show();
		HerosReturns_Shop_Buttontab04_tips:Show();
		HerosReturns_Shop_ButtonLeft_Image5:Show();
		HerosReturns_Shop_ButtonLeft_Image5_2:Hide();
	end
	
	-- bi¬u hi®n ð¬ lan
	if g_HerosReturns_Shop_HlLevel <= 0 then
		HerosReturns_Shop2TextBK:Hide();
		HerosReturns_ShopTextBK:Show();
	else
		HerosReturns_Shop2TextBK:Show();
		HerosReturns_ShopTextBK:Hide();
		
		if g_HerosReturns_Shop_HlLevelIamge[ g_HerosReturns_Shop_HlLevel ] ~= nil then
			HerosReturns_Shop2Text_Image:SetText( g_HerosReturns_Shop_HlLevelIamge[ g_HerosReturns_Shop_HlLevel ] );
		end
	end
	
end


--näy sinh cái m¾i ðÕi t® s±
function HerosReturns_Shop_UpdateDaibi()

	if g_HerosReturns_Shop_HlLevel <= 0 then
		HerosReturns_ShopText3:SetText(ScriptGlobal_Format("#{HJHL_201224_54}", g_HerosReturns_Shop_HYDaibi))
	else
		HerosReturns_Shop2Text3:SetText(ScriptGlobal_Format("#{HJHL_201224_54}", g_HerosReturns_Shop_HYDaibi))
	end

end

--näy sinh cái m¾i hÕn c¤u
function HerosReturns_Shop_UpdateItemLimit()
	--hÕn c¤u s¯ l¥n
	for i = 1, table.getn(g_HerosReturns_Shop_ScrollBar) do
		if g_HerosReturns_Shop_ScrollBar[i] ~= nil then
			local nIndex, nItemId, nItemShowId, nItemNum, nCredit, nLimit = GetHerosReturnsShopItem(i)
			if nIndex == nil or nItemShowId == nil or nLimit == nil then
				break;
			end
						
			local nBuyCnt = HerosReturns_Shop_GetLimitCount(nIndex)
			--PushDebugMessage("LLL.."..nIndex.." "..nBuyCnt.." "..nLimit)
			local str = ScriptGlobal_Format("#{HJHL_201224_58}", nLimit-nBuyCnt, nLimit)
			if nBuyCnt >= nLimit then
				g_HerosReturns_Shop_ScrollBar[i]:GetSubItem("HerosReturns_Shop_CoinAItem1_IconMark"):Show()
				g_HerosReturns_Shop_ScrollBar[i]:GetSubItem("HerosReturns_Shop_CoinAItem1_Num"):Show()
				g_HerosReturns_Shop_ScrollBar[i]:GetSubItem("HerosReturns_Shop_CoinAItem1_Num"):SetText("#cFF0000"..str)
			else
				g_HerosReturns_Shop_ScrollBar[i]:GetSubItem("HerosReturns_Shop_CoinAItem1_IconMark"):Hide()
				g_HerosReturns_Shop_ScrollBar[i]:GetSubItem("HerosReturns_Shop_CoinAItem1_Num"):Show()
				g_HerosReturns_Shop_ScrollBar[i]:GetSubItem("HerosReturns_Shop_CoinAItem1_Num"):SetText("#G"..str)
			end
		end
	end
end

--thu hoÕch v§t ph¦m ðã ð±i s±
function HerosReturns_Shop_GetLimitCount(nIndex)
	if nIndex < 1 then
		return -1
	end 	
	
	local MDData = nil
	for i = 1, table.getn(g_HerosReturns_Shop_Limit_MD) do
		if nIndex > 3*(i-1) and nIndex <= 3*i then
			MDData = g_HerosReturns_Shop_Limit_MD[i]
			break
		end
	end

	local ret = -1
	if MDData ~= nil then
		local temp = math.mod(nIndex-1, 3) --0,1,2
		if temp == 0 then
			ret = math.mod(MDData, 1000)
		elseif temp == 1 then
			ret = math.mod(math.floor(MDData/1000), 1000)
		elseif temp == 2 then
			ret = math.mod(math.floor(MDData/1000000),1000)
		end
	end
	
	return ret
end


function HerosReturns_Shop_ActionItem_Clicked( index )
	local nCount = GetHerosReturnsShopItemCount()
	if index < 1 or index > nCount then
		return
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnBuyShopItem" )
		Set_XSCRIPT_ScriptID(808110)
		Set_XSCRIPT_Parameter(0,index)
		Set_XSCRIPT_Parameter(1,0)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()

end

--näy sinh cái m¾i ði¬m ðö
function HerosReturns_Shop_UpdateRedPoint()

	for i = 1, 4 do
		if g_HerosReturns_Shop_RedPointState[i] == 1 then
			g_HerosReturns_Shop_RedPoint[i]:Show()
		else
			g_HerosReturns_Shop_RedPoint[i]:Hide()
		end
	end
	
end

--trang m£t c¡t  1, tr· v« l­ quy  2, giang h° cáo l®nh  3, vinh quy các
function HerosReturns_Shop_FenYe_Clicked(index)
	if index < 1 or index > 4 then
		return
	end
	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnOpenUI" ); 		-- ???
		Set_XSCRIPT_ScriptID( 808110 );						-- ????
		Set_XSCRIPT_Parameter(0, index)
		Set_XSCRIPT_ParamCount( 1 );						-- ????
	Send_XSCRIPT()
	
	
	Variable:SetVariable("HerosReturnsUIPos", HerosReturns_Shop_FrameFull:GetProperty("UnifiedPosition"), 1)
end

function HerosReturns_Shop_OnHidden()
	for i = 1, table.getn(g_HerosReturns_Shop_ActionButton) do
		if g_HerosReturns_Shop_ActionButton[i] ~= nil then
			g_HerosReturns_Shop_ActionButton[i]:SetActionItem(-1)
			g_HerosReturns_Shop_ActionButton[i] = nil
		end
	end
	for i = 1, table.getn(g_HerosReturns_Shop_ScrollBar) do
		if g_HerosReturns_Shop_ScrollBar[i] ~= nil then
			g_HerosReturns_Shop_ScrollBar[i] = nil
		end
	end
	HerosReturns_Shop_Lace:Clear()
	Variable:SetVariable("HerosReturnsUIPos", HerosReturns_Shop_FrameFull:GetProperty("UnifiedPosition"), 1)
end

function HerosReturns_Shop_Close()
	this:Hide()
end

function HerosReturns_Shop_Frame_On_ResetPos()
  HerosReturns_Shop_FrameFull:SetProperty("UnifiedPosition", g_HerosReturns_Shop_Frame_UnifiedPosition);
end

function HerosReturns_Shop_On_SetLastPos()
	local CurUIPos = Variable:GetVariable("HerosReturnsUIPos")
	if( CurUIPos ~= nil) then
	    HerosReturns_Shop_FrameFull:SetProperty("UnifiedPosition", CurUIPos )
	end
end
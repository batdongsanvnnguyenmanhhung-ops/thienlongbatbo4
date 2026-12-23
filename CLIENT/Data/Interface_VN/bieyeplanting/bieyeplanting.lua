-------------------------------------------------------
--¼ÒÔ°Ñø³É²ÄÁÏ²ú³öÍæ·¨Éè¼Æ
-----------------------------------------------------------

local MAX_OBJ_DISTANCE = 3.0
local objCared = -1

local g_BieYePlanting_Index = -1--0£º½¨Öþ1 1£º½¨Öþ2--¸Ã²ÎÊý½ö´«Öµ

local g_BieYePlanting_TypeMax = 3--×î´óÈÎÎñÀàÐÍÊý£º1£ºÍÚ¿ó 2£ºÑøÓã 3£ºÖÖÊ÷
local g_BieYePlanting_Type = 0--µ±Ç°ÈÎÎñÀàÐÍ£º1£ºÍÚ¿ó 2£ºÑøÓã 3£ºÖÖÊ÷

local g_BieYePlanting_LevelMax = 5--½¨ÖþµÈ¼¶×î´óÖµ
local g_BieYePlanting_Level = 0--µ±Ç°½¨ÖþµÈ¼¶

local g_BieYePlanting_Page = 0--Ä¬ÈÏÑ¡ÔñµÄÏû·Ñ·½Ê½ 1£º½ðÇ® 2£ºÔª±¦
local g_BieYePlanting_BtnIndex = 1--Ä¬ÈÏÑ¡ÏîÏÂ±ê

--ÈýÖÖ½çÃæ·Ö±ð¶ÔÓ¦µÄ¾²Ì¬ÏÔÊ¾ÄÚÈÝ
local g_BieYePlanting_Text = 
{
	[1] = {title="#{JYYC_160622_70}", desc="#{JYYC_160622_71}", tab1="#{JYYC_160622_147}", tab2="#{JYYC_160622_148}", content="#{JYYC_160622_73}", confirm="#{JYYC_160622_80}", timetext="#{JYYC_160622_77}", output="#{JYYC_160622_79}", star="#{JYYC_160622_167}", checktext="#{JYYC_160622_306}", checktips="#{JYYC_160622_307}", },
	[2] = {title="#{JYYC_160622_106}", desc="#{JYYC_160622_107}", tab1="#{JYYC_160622_149}", tab2="#{JYYC_160622_150}", content="#{JYYC_160622_109}", confirm="#{JYYC_160622_116}", timetext="#{JYYC_160622_113}", output="#{JYYC_160622_115}", star="#{JYYC_160622_172}", checktext="#{JYYC_160622_309}", checktips="#{JYYC_160622_310}", },
	[3] = {title="#{JYYC_160622_21}", desc="#{JYYC_160622_22}", tab1="#{JYYC_160622_142}", tab2="#{JYYC_160622_143}", content="#{JYYC_160622_24}", confirm="#{JYYC_160622_31}", timetext="#{JYYC_160622_28}", output="#{JYYC_160622_30}", star="#{JYYC_160622_159}", checktext="#{JYYC_160622_303}", checktips="#{JYYC_160622_304}", },
}

--×ó²àÁÐ±íÊý¾Ý
local g_BieYePlanting_ListImage = "Ach_AchIcon_Cup"
local g_BieYePlanting_ListImageSet = "Ach"
local g_BieYePlanting_LeftButton = {}	--×ó²àÁÐ±í¿Ø¼þ¼¯ºÏ£¨°üº¬Ò»¼¶¶þ¼¶¿Ø¼þ£©
local g_BieYePlanting_ItemID = {}			--×ó²àÁÐ±íÊý¾Ý¼¯ºÏ£¨°üº¬Ò»¼¶¶þ¼¶Êý¾Ý£©
local g_BieYePlanting_Select = {}--Ä¬ÈÏÑ¡ÖÐÁÐ±íÏî

--Ò»¼¶²Ëµ¥Êý¾Ý£ºbutton¿Ø¼þ nameÏÔÊ¾ÄÚÈÝ time´ú±íµÄÊ±¼äÖµ CurShowListµ±Ç°Ò»¼¶²Ëµ¥ÏÂµÄ×ÓÁÐ±íÊÇ·ñÕ¹¿ª
local g_BieYePlanting_ItemData = 
{
	[1] = {ctrl = nil, name = "#{JYYC_160622_144}", time = 2, CurShowList = 0, },
	[2] = {ctrl = nil, name = "#{JYYC_160622_145}", time = 6, CurShowList = 0, },
	[3] = {ctrl = nil, name = "#{JYYC_160622_146}", time = 10, CurShowList = 0, },
}

--¶þ¼¶²Ëµ¥Êý¾Ý
local g_BieYePlanting_SubItemData = 
{
	[1] = {button = {}, name = {}, nID = {}, },
	[2] = {button = {}, name = {}, nID = {}, },
	[3] = {button = {}, name = {}, nID = {}, },
}

--ÐÇ¼¶ÏÔÊ¾
local g_BieYePlanting_Stars = {}

--¶þ´ÎÈ·ÈÏÊÇ·ñ°´ÏÂ
local g_BieYePlanting_SecConfirm = 1

function BieYePlanting_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("MONEY_CHANGE_EX",false)
	this:RegisterEvent("MONEYJZ_CHANGE_EX",false)
	this:RegisterEvent("UPDATE_YUANBAO")
end

function BieYePlanting_OnLoad()
	g_BieYePlanting_Stars={
			BieYePlanting_Star1,
			BieYePlanting_Star2,
			BieYePlanting_Star3,
			BieYePlanting_Star4,
			BieYePlanting_Star5,
	}
	for i=1,g_BieYePlanting_LevelMax do
		g_BieYePlanting_Stars[i]:Hide()
	end
end

function BieYePlanting_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == 2016062111 ) then
		local objid = Get_XParam_INT(0)
		local ntype = Get_XParam_INT(1)
		local nindex = Get_XParam_INT(2)
		local nlevel = Get_XParam_INT(3)
		--´ò¿ª½çÃæ
		if ntype ~= nil and ntype > 0 and ntype <= g_BieYePlanting_TypeMax and nindex ~= nil and nindex >= 0 and nindex <= 1 and nlevel ~= nil and nlevel > 0 and nlevel <= g_BieYePlanting_LevelMax then
			--¹Ø×¢npc
			if objid ~= nil and objid ~= -1 then
				objCared = DataPool : GetNPCIDByServerID(tonumber(objid))
				this:CareObject(objCared, 1, "BieYePlanting")
			end
			--ÏÔÊ¾½çÃæ
			this:Show()
			g_BieYePlanting_Type = ntype--1£ºÍÚ¿ó 2£ºÑøÓã 3£ºÖÖÊ÷
			g_BieYePlanting_Index = nindex--0£º½¨Öþ1 1£º½¨Öþ2
			g_BieYePlanting_Level = nlevel--½¨ÖþµÈ¼¶	
			--¸üÐÂÊý¾Ý
			BieYePlanting_UpdateList()
			
			--Òýµ¼ÈÎÎñtips
			BieYePlanting_OK_Animate:Play(false)
			if ntype == 1 then
				if DataPool:Lua_IsHaveMission(1857) > 0 then
					local misIndex = DataPool:GetPlayerMissionIndexByID(1857)
					if DataPool:GetPlayerMission_Variable(misIndex, 1) == 0 then
						CloseFreshManGuide()	
						local fX, fY = this:GetChildOffset("BieYePlanting_OK")
						OpenFreshManGuide(1, 121, fX+40, fY+25, "BieYePlanting", "southwest")	
						BieYePlanting_OK_Animate:Play(true)
					end
				end
			elseif ntype == 3 then
				if DataPool:Lua_IsHaveMission(1858) > 0 then
					local misIndex = DataPool:GetPlayerMissionIndexByID(1858)
					if DataPool:GetPlayerMission_Variable(misIndex, 1) == 0 then
						CloseFreshManGuide()	
						local fX, fY = this:GetChildOffset("BieYePlanting_OK")
						OpenFreshManGuide(1, 122, fX+40, fY+25, "BieYePlanting", "southwest")	
						BieYePlanting_OK_Animate:Play(true)
					end
				end
			elseif ntype == 2 then
				if DataPool:Lua_IsHaveMission(1859) > 0 then
					local misIndex = DataPool:GetPlayerMissionIndexByID(1859)
					if DataPool:GetPlayerMission_Variable(misIndex, 1) == 0 then
						CloseFreshManGuide()	
						local fX, fY = this:GetChildOffset("BieYePlanting_OK")
						OpenFreshManGuide(1, 123, fX+40, fY+25, "BieYePlanting", "southwest")	
						BieYePlanting_OK_Animate:Play(true)
					end
				end
			end
		else
			--¹Ø±Õ½çÃæ
			if this:IsVisible() then
				BieYePlanting_Close()
			end
		end
  elseif ( event == "OBJECT_CARED_EVENT" ) then
		if(tonumber(arg0) ~= objCared) then
			return
		end
		--Èç¹ûºÍNPCµÄ¾àÀë´óÓÚÒ»¶¨¾àÀë»òÕß±»É¾³ý£¬×Ô¶¯¹Ø±Õ
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			--¹Ø±Õ½çÃæ
			BieYePlanting_Close()
		end	
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		--¹Ø±Õ½çÃæ
		BieYePlanting_Close()
	-- ½ðÇ®±ä¸ü
	elseif event == "MONEY_CHANGE_EX" or event == "MONEYJZ_CHANGE_EX" then
		BieYePlanting_MoneyUpdate()
	elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		BieYePlanting_YuanbaoUpdate()
	end
end

--=========================================================
--½ðÇ®Ë¢ÐÂ
--=========================================================
function BieYePlanting_MoneyUpdate()
	BieYePlanting_Cost_HaveJiaoZiNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	BieYePlanting_Cost_HaveGoldNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
--Ôª±¦Ë¢ÐÂ
--=========================================================
function BieYePlanting_YuanbaoUpdate()
	BieYePlanting_Cost_HaveYuanBaoNum : SetText (tostring(Player:GetData("YUANBAO")))
end

--¸üÐÂ½çÃæ
function BieYePlanting_UpdateList()	
	if g_BieYePlanting_Index == nil or g_BieYePlanting_Index < 0 or g_BieYePlanting_Index > 1 then
		return
	end	
	if g_BieYePlanting_Type == nil or g_BieYePlanting_Type <= 0 or g_BieYePlanting_Type > g_BieYePlanting_TypeMax then
		return
	end
	if g_BieYePlanting_Level == nil or g_BieYePlanting_Level <= 0 or g_BieYePlanting_Level > g_BieYePlanting_LevelMax then
		return
	end
	
	--±êÌâ
	BieYePlanting_DragTitle:SetText( ScriptGlobal_Format( g_BieYePlanting_Text[g_BieYePlanting_Type].title, g_BieYePlanting_Index+1 ) )
	--ÃèÊö
	BieYePlanting_Info:SetText( g_BieYePlanting_Text[g_BieYePlanting_Type].desc )
	--TabÄÚÈÝ
	BieYePlanting_Button1:SetText( g_BieYePlanting_Text[g_BieYePlanting_Type].tab1 )
	BieYePlanting_Button2:SetText( g_BieYePlanting_Text[g_BieYePlanting_Type].tab2 )	
	--ÏêÇé--É¾³ý~²»ÒªÁËÓÖ~
	--BieYePlanting_TXT:SetText( g_BieYePlanting_Text[g_BieYePlanting_Type].content )	
	--ÐÇÐÇ
	BieYePlanting_Info2:SetText( g_BieYePlanting_Text[g_BieYePlanting_Type].star )
	--°´Å¥
	BieYePlanting_OK:	SetText( g_BieYePlanting_Text[g_BieYePlanting_Type].confirm )	
	--½ðÇ®
	BieYePlanting_MoneyUpdate()
	--Ôª±¦
	BieYePlanting_YuanbaoUpdate()
	
	--Çå¿ÕÒ³Ç©
	g_BieYePlanting_Page = 0
	g_BieYePlanting_BtnIndex = 1
	--Ä¬ÈÏÑ¡ÖÐ½ðÇ®Ò³²¢ÇÐ»»µ½¸ÃÒ³
	local nPage = 1
	BieYePlanting_SwitchPage(nPage)
end

--ÇÐ»»µ½Ö¸¶¨Ò³Ç©£º´ò¿ª½çÃæµ÷ÓÃÒ»´Î Ò³Ç©µãÑ¡µ÷ÓÃÒ»´Î
function BieYePlanting_SwitchPage( nPage )
	if nPage == nil or nPage < 1 or nPage > 2 then
		return
	end
	if g_BieYePlanting_Type == nil or g_BieYePlanting_Type <= 0 or g_BieYePlanting_Type > g_BieYePlanting_TypeMax then
		return
	end	

	--Ò³Ç©Ã»±ä
	if nPage == g_BieYePlanting_Page then
		return
	end
	
	--È¡ÏûÔ­°´Å¥Ñ¡ÖÐ
	if g_BieYePlanting_Page == 1 then
		BieYePlanting_Button1:SetCheck(0)
	elseif g_BieYePlanting_Page == 2 then
		BieYePlanting_Button2:SetCheck(0)
	end

	--ÐÂ°´Å¥Ñ¡ÖÐ
	if nPage == 1 then
		BieYePlanting_Button1:SetCheck(1)
	elseif nPage == 2 then
		BieYePlanting_Button2:SetCheck(1)
	end
	
	--±£´æµ±Ç°Ò³Ç©
	g_BieYePlanting_Page = nPage
	
	--Ôª±¦È·ÈÏ
	if g_BieYePlanting_Page == 1 then
		BieYePlanting_Bk3:Hide()
	elseif g_BieYePlanting_Page == 2 then
		BieYePlanting_Bk3:Show()
		BieYePlanting_Bk3_Check_Text:SetText( g_BieYePlanting_Text[g_BieYePlanting_Type].checktext )	
		BieYePlanting_Bk3_Check:SetToolTip( g_BieYePlanting_Text[g_BieYePlanting_Type].checktips )	
		g_BieYePlanting_SecConfirm = tonumber(NpcShop:GetBieYePlantingComfirmDirectly(g_BieYePlanting_Type))
		if g_BieYePlanting_SecConfirm == 0 then
			BieYePlanting_Bk3_Check:SetCheck(1)
		else
			BieYePlanting_Bk3_Check:SetCheck(0)
		end
	end
	
	--¼ÓÔØµ±Ç°Ò³Ç©ÏÂµÄÁÐ±íÊý¾Ý
	BieYePlanting_LeftLoad()
	
	--¼ÆËãµ±Ç°Ä¬ÈÏÑ¡Ïî
	BieYePlanting_ItemDataChanged(g_BieYePlanting_BtnIndex)--Ä¬ÈÏµÚÒ»¸öÒ»¼¶²Ëµ¥
end

--×ó²àÀàÐÍ¼ÓÔØ		
function BieYePlanting_LeftLoad()
	if g_BieYePlanting_Type == nil or g_BieYePlanting_Type <= 0 or g_BieYePlanting_Type > g_BieYePlanting_TypeMax then
		return
	end
	if g_BieYePlanting_Page == nil or g_BieYePlanting_Page < 1 or g_BieYePlanting_Page > 2 then
		return
	end

	--Êý¾ÝÇå¿Õ
	BieYePlanting_Bk1:CleanAllElement("BieYePlanting")
	BieYePlanting_Bk1:SetVertScrollbarHide()
	g_BieYePlanting_LeftButton = {}
	g_BieYePlanting_ItemID = {}
	g_BieYePlanting_Select = {}--Ä¬ÈÏÑ¡ÖÐ
	for i=1,table.getn(g_BieYePlanting_ItemData) do
		g_BieYePlanting_ItemData[i].ctrl = nil
	end

	--Ôö¼ÓÀàÐÍ¿Ø¼þ£º°´Ê±³¤·ÖÀà2¡¢6¡¢10
	for i=1,table.getn(g_BieYePlanting_ItemData) do
		BieYePlanting_AddCatalog(i)
		BieYePlanting_AddID(i,0)--0-Ò»¼¶²Ëµ¥
		--Ôö¼Ó×ÓÀàÐÍ¿Ø¼þ£º°´µÈ¼¶·ÖÀà1-5
		for j=1,g_BieYePlanting_LevelMax do
			local	nID, szName = BieYeUI:GetMaterialOutputName(g_BieYePlanting_Page,g_BieYePlanting_Type,j,g_BieYePlanting_ItemData[i].time)
			BieYePlanting_AddText(i,j,nID,szName)
			BieYePlanting_AddID(i,j)--1-¶þ¼¶²Ëµ¥
		end			
	end
	
	--BieYePlanting_Bk1:SetVertScrollbarPosition(g_BieYePlanting_ScrollbarPos)
	--°ÑËùÓÐµÄ×´Ì¬ÖÃÎª²»ÏÔÊ¾
	BieYePlanting_ClearAllShowListStatus()
	BieYePlanting_Bk1:Flash()
end

--Ôö¼ÓÀàÐÍ¿Ø¼þ
function BieYePlanting_AddCatalog(nIndex)
	if nIndex == nil or nIndex <= 0 or nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
	local itemCatalog = BieYePlanting_Bk1:AddItemElement( "BieYeFurniturePlant", "LEFT", "BieYePlanting","" ,"")
	itemCatalog:SetProperty("AchievementWindowCatalogButtonHover","AchievementHoverSection")
	local szText = "#e010101#cFDEACA"..g_BieYePlanting_ItemData[nIndex].name
	itemCatalog:AddTextCatalogTextAndImage(szText,g_BieYePlanting_ListImage,g_BieYePlanting_ListImageSet)
	g_BieYePlanting_ItemData[nIndex].ctrl = itemCatalog
	table.insert(g_BieYePlanting_LeftButton,itemCatalog)
end

--Ôö¼Ó×ÓÀàÐÍ¿Ø¼þ
function BieYePlanting_AddText(nIndex,nSubIndex,nID,szName)
	if nIndex == nil or nIndex <= 0 or nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
	if nSubIndex == nil or nSubIndex <= 0 or nSubIndex > g_BieYePlanting_LevelMax then
		return
	end
	if g_BieYePlanting_Level == nil or g_BieYePlanting_Level <= 0 or g_BieYePlanting_Level > g_BieYePlanting_LevelMax then
		return
	end
	if nID == nil or nID <= 0 or szName == nil then
		return
	end
	
	local itemText = BieYePlanting_Bk1:AddItemElement("BieYeFurniturePlantText","LEFT","BieYePlanting","","")
	itemText:SetProperty("AchievementWindowButtonTextHover","AchievementHoverSection")
	local szText = ""
	if nSubIndex <= g_BieYePlanting_Level then 
		szText = "#e010101#cFDEACA"..szName
	else
		szText = "#c787777"..szName
	end
	itemText:AddTextTextAndImage(szText,"","")
	itemText:Hide()		--¸Õ¿ªÊ¼×Ó¿Ø¼þ²»¿É¼û
	g_BieYePlanting_SubItemData[nIndex].button[nSubIndex] = itemText
	g_BieYePlanting_SubItemData[nIndex].name[nSubIndex] = szText
	g_BieYePlanting_SubItemData[nIndex].nID[nSubIndex] = nID
	table.insert(g_BieYePlanting_LeftButton,itemText)
end

--Ôö¼ÓÀàÐÍIDºÍ×ÓÀàÐÍIDÊý¾Ý
function BieYePlanting_AddID(nIndex,nSubIndex)
	if nIndex == nil or nIndex <= 0 or nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
	if nSubIndex == nil or nSubIndex < 0 or nSubIndex > g_BieYePlanting_LevelMax then
		return
	end
	
	local nItem = {}
	nItem.nIndex = nIndex
	nItem.nSubIndex = nSubIndex
	table.insert(g_BieYePlanting_ItemID,nItem)
end

--°ÑËùÓÐµÄ×´Ì¬ÖÃÎª²»ÏÔÊ¾
function BieYePlanting_ClearAllShowListStatus()
	for nIndex = 1, table.getn(g_BieYePlanting_ItemData) do	
		if g_BieYePlanting_ItemData[nIndex] ~= nil and g_BieYePlanting_ItemData[nIndex].ctrl ~= nil then
			g_BieYePlanting_ItemData[nIndex].CurShowList = 0
		end
	end
end

--Çå³ýÇøÓò¿Ø¼þµÄËùÓÐ×´Ì¬
function BieYePlanting_ClearAllStatus()
	for nIndex = 1, table.getn(g_BieYePlanting_ItemData) do	
		--Çå¿ÕÒ»¼¶²Ëµ¥Ñ¡ÖÐ
		if g_BieYePlanting_ItemData[nIndex].ctrl ~= nil then
			g_BieYePlanting_ItemData[nIndex].ctrl:SetCatalogButtonSelect(false)
		end
		--Çå¿Õ¶þ¼¶²Ëµ¥Ñ¡ÖÐ		
		for nSubIndex = 1, g_BieYePlanting_LevelMax do
			if nil ~= g_BieYePlanting_SubItemData[nIndex].button[nSubIndex] then
				g_BieYePlanting_SubItemData[nIndex].button[nSubIndex]:Hide()	--×ÓÇøÈ«²¿Òþ²Ø
				g_BieYePlanting_SubItemData[nIndex].button[nSubIndex]:SetTextCatalogSelected(false)	--²»Ñ¡ÖÐ
			end
		end		
	end	
end

--ÇÐ»»µ½Ö¸¶¨Ñ¡Ïî£ºÇÐ»»Ò³Ç©µ÷ÓÃÒ»´Î µãÑ¡Ñ¡Ïîµ÷ÓÃÒ»´Î
function BieYePlanting_ItemDataChanged( nBtnIndex )
	if nBtnIndex == nil or nBtnIndex <= 0 or nBtnIndex > table.getn(g_BieYePlanting_LeftButton) then 
		return
	end
	
	local nItem = g_BieYePlanting_ItemID[nBtnIndex]
	if nItem == nil then
		return
	end
	
	--¼ÇÂ¼Ñ¡ÖÐÏî
	g_BieYePlanting_BtnIndex = nBtnIndex
	
	--Çå¿ÕËùÓÐ×´Ì¬
	BieYePlanting_ClearAllStatus()
	
	--Ë¢ÐÂÑ¡ÖÐ×´Ì¬£¬Ë¢ÐÂ²Ëµ¥¶ÔÓ¦µÄÏêÏ¸ÐÅÏ¢
	if nItem.nSubIndex == 0 then		--Ò»¼¶²Ëµ¥	
		BieYePlanting_ItemButtonUpdate( nItem.nIndex )	
		BieYePlanting_ItemDetailUpdate( nItem.nIndex )	
	else		--¶þ¼¶²Ëµ¥	
		BieYePlanting_SubItemButtonUpdate( nItem.nIndex, nItem.nSubIndex )	
		BieYePlanting_SubItemDetailUpdate( nItem.nIndex, nItem.nSubIndex )	
	end

	BieYePlanting_Bk1:Flash()
end

--µã»÷Ò»¼¶²Ëµ¥£¬¸üÐÂÒ»¼¶²Ëµ¥×´Ì¬
function BieYePlanting_ItemButtonUpdate( nIndex )
	if nIndex <= 0 or nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
		
	--ÏÈ°ÑËùÓÐµÄ×´Ì¬ÖÃÎª²»ÏÔÊ¾
	local iOldCurShowList = g_BieYePlanting_ItemData[nIndex].CurShowList
	BieYePlanting_ClearAllShowListStatus()
	
	--Èç¹ûÕ¹¿ª×´Ì¬£¬Ôò¹Ø±Õ£»Èç¹û¹Ø±Õ×´Ì¬£¬ÔòÕ¹¿ª
	if iOldCurShowList > 0 then
		g_BieYePlanting_ItemData[nIndex].CurShowList = 0	
		g_BieYePlanting_ItemData[nIndex].ctrl:SetCatalogButtonSelect(false)	
	else			
		g_BieYePlanting_ItemData[nIndex].CurShowList = 1
		g_BieYePlanting_ItemData[nIndex].ctrl:SetCatalogButtonSelect(true)		
		--ÏÔÊ¾ËùÓÐ×ÓÇøÓò
		for SubIndex = 1, g_BieYePlanting_LevelMax do
			if nil ~= g_BieYePlanting_SubItemData[nIndex].button[SubIndex] then
				g_BieYePlanting_SubItemData[nIndex].button[SubIndex]:Show()	--È«²¿ÏÔÊ¾
				g_BieYePlanting_SubItemData[nIndex].button[SubIndex]:SetTextCatalogSelected(false)	--²»Ñ¡ÖÐ
			end
		end
	end	
end
--µã»÷Ò»¼¶²Ëµ¥
function BieYePlanting_ItemDetailUpdate( nIndex )
	if nIndex <= 0 or nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
	if g_BieYePlanting_Level == nil or g_BieYePlanting_Level <= 0 or g_BieYePlanting_Level > g_BieYePlanting_LevelMax then
		return
	end
		
	--Õ¹¿ªÓë·ñµÄ×´Ì¬ÒÑ¸üÐÂ£¬Ö»ÐèÒª¼ì²éÊÇ·ñÐèÒªÏÔÊ¾×ÓÁÐ±í¼´¿É
	if g_BieYePlanting_ItemData[nIndex].CurShowList > 0 then
		--ÏÔÊ¾
		BieYePlanting_SubItemButtonUpdate( nIndex, g_BieYePlanting_Level )
		BieYePlanting_SubItemDetailUpdate( nIndex, g_BieYePlanting_Level )
	end
end

--µã»÷¶þ¼¶²Ëµ¥£¬¸üÐÂ¶þ¼¶²Ëµ¥×´Ì¬
function BieYePlanting_SubItemButtonUpdate( nIndex, nSubIndex )
	if nIndex <= 0 or nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
	if nSubIndex <= 0 or nSubIndex > g_BieYePlanting_LevelMax then
		return
	end
		
	--ÏÔÊ¾µ±Ç°ËùÔÚµÄÒ»¼¶²Ëµ¥ÏÂµÄËùÓÐ¶þ¼¶²Ëµ¥
	for SubIndex = 1, g_BieYePlanting_LevelMax do
		if nil ~= g_BieYePlanting_SubItemData[nIndex].button[SubIndex] then
			g_BieYePlanting_SubItemData[nIndex].button[SubIndex]:Show()	--È«²¿ÏÔÊ¾
			g_BieYePlanting_SubItemData[nIndex].button[SubIndex]:SetTextCatalogSelected(false)	--²»Ñ¡ÖÐ
		end
	end
	
	--ÉèÖÃËùÊôÒ»¼¶²Ëµ¥µÄÑ¡ÖÐ×´Ì¬
	if nil ~= g_BieYePlanting_ItemData[nIndex] and nil ~= g_BieYePlanting_ItemData[nIndex].ctrl then
		g_BieYePlanting_ItemData[nIndex].ctrl:SetCatalogButtonSelect(true)
	end
	
	--ÉèÖÃËùÊôµÄ¶þ¼¶²Ëµ¥µÄÑ¡ÖÐ×´Ì¬
	if nil ~= g_BieYePlanting_SubItemData[nIndex].button[nSubIndex] then
		g_BieYePlanting_SubItemData[nIndex].button[nSubIndex]:SetTextCatalogSelected(true)	--Ñ¡ÖÐ
	end	
end
--µã»÷¶þ¼¶²Ëµ¥£¬ÏÔÊ¾µ±Ç°²Ëµ¥¶ÔÓ¦µÄÏêÏ¸ÐÅÏ¢
function BieYePlanting_SubItemDetailUpdate( nIndex, nSubIndex )
	if nIndex <= 0 or nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
	if nSubIndex <= 0 or nSubIndex > g_BieYePlanting_LevelMax then
		return
	end
	
	--ÓÒ²àÏÔÊ¾µ±Ç°²Ëµ¥¶ÔÓ¦µÄÏêÏ¸ÐÅÏ¢
	g_BieYePlanting_Select.nIndex = nIndex
	g_BieYePlanting_Select.nSubIndex = nSubIndex	
	BieYePlanting_ShowDetail( nIndex, nSubIndex )	
end

--µã»÷×ó²àÑ¡Ïî
function BieYePlanting_ListContentItemClick()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local curClickIndex = tonumber(string.sub(arg0, ePos + 1, -1))
	if curClickIndex + 1 > 0 then
		BieYePlanting_ItemDataChanged( curClickIndex + 1 )
	end
end

--ÏÔÊ¾Ï¸½Ú
function BieYePlanting_ShowDetail(nIndex, nSubIndex)
	if nIndex <= 0 or nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
	if nSubIndex <=0 or nSubIndex > g_BieYePlanting_LevelMax then
		return
	end
	
	local	nID = g_BieYePlanting_SubItemData[nIndex].nID[nSubIndex]
	if nID == nil or nID <= 0 then
		return
	end
	
	if g_BieYePlanting_Page == nil or g_BieYePlanting_Page < 1 or g_BieYePlanting_Page > 2 then
		return
	end
	
	--»ñµÃÊý¾Ý
	local nDataID, nMoney, nYuanbao, nTime, nCount = BieYeUI:GetMaterialOutputData(nID)
	if nDataID == nil or nDataID < 0 or nMoney == nil or nMoney < 0 or nYuanbao == nil or nYuanbao < 0 or nTime == nil or nTime <= 0 or nCount == nil or nCount <= 0 then
		return
	end
	
	--ÏÔÊ¾Ä£ÐÍ
	BieYePlanting__FakeObject:SetFakeObject("")
	BieYeUI:BieYePlantingSetModel(nDataID)
	BieYePlanting__FakeObject:SetFakeObject("BieYePlanting")
		
	--ÏÔÊ¾ÐÇ¼¶
	for i=1,nSubIndex do
		g_BieYePlanting_Stars[i]:SetProperty("Animate", "Animate_Card_NoFlashStar")
		g_BieYePlanting_Stars[i]:Show()
	end
	for i=nSubIndex+1, g_BieYePlanting_LevelMax do
		g_BieYePlanting_Stars[i]:SetProperty("Animate", "Animate_Card_DarkStar")
		g_BieYePlanting_Stars[i]:Show()
	end
		
	--ÏÔÊ¾ÏêÇé
  if g_BieYePlanting_Page == 1 then
  	BieYePlanting_Bk2_DemandYuanbao:Hide()
  	BieYePlanting_Bk2_DemandMoney:Show()
		BieYePlanting_Bk2_DemandMoney:SetProperty("MoneyNumber", nMoney)
	elseif g_BieYePlanting_Page == 2 then
  	BieYePlanting_Bk2_DemandMoney:Hide()
  	BieYePlanting_Bk2_DemandYuanbao:Show()
		BieYePlanting_Bk2_DemandYuanbao:SetText( ScriptGlobal_Format( "#{JYYC_160622_26}", nYuanbao ) )
	end
	BieYePlanting_Bk2_Text1Info:SetText( g_BieYePlanting_Text[g_BieYePlanting_Type].timetext )
	BieYePlanting_Bk2_Time:SetText( nTime.." gi¶ " )
	BieYePlanting_Bk2_Number:SetText( ScriptGlobal_Format( g_BieYePlanting_Text[g_BieYePlanting_Type].output, nCount ) )	
end

--Ðý×ªÄ£ÐÍ£¨Ïò×ó)
function BieYePlanting_TurnLeft(start)
	--Ïò×óÐý×ª¿ªÊ¼
	if(start==1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		BieYePlanting__FakeObject:RotateBegin(-0.3);
	--Ïò×óÐý×ª½áÊø
	else
		BieYePlanting__FakeObject:RotateEnd();
	end
end

--Ðý×ªÄ£ÐÍ£¨ÏòÓÒ)
function BieYePlanting_TurnRight(start)
	--ÏòÓÒÐý×ª¿ªÊ¼
	if( start==1 and CEArg:GetValue("MouseButton")=="LeftButton") then
		BieYePlanting__FakeObject:RotateBegin(0.3);
	--ÏòÓÒÐý×ª½áÊø
	else
		BieYePlanting__FakeObject:RotateEnd();
	end
end

--¹Ø±Õ½çÃæ
function BieYePlanting_Close()
	--Êý¾ÝÇå¿Õ
	g_BieYePlanting_Type = 0--1£ºÍÚ¿ó 2£ºÑøÓã 3£ºÖÖÊ÷
	g_BieYePlanting_Index = -1--0£º½¨Öþ1 1£º½¨Öþ2
	g_BieYePlanting_Level = 0--½¨ÖþµÈ¼¶
	g_BieYePlanting_Page = 0--Ä¬ÈÏÑ¡ÔñµÄÏû·Ñ·½Ê½ 1£º½ðÇ® 2£ºÔª±¦
	g_BieYePlanting_BtnIndex = 1--Ä¬ÈÏÑ¡ÏîÏÂ±ê
	
	--ÁÐ±íÇå¿Õ
	--BieYePlanting_Bk1:CleanAllElement("BieYePlanting")
	--g_BieYePlanting_LeftButton = {}
	--g_BieYePlanting_ItemID = {}
	--g_BieYePlanting_Select = {}--Ä¬ÈÏÑ¡ÖÐ
	BieYePlanting__FakeObject:SetFakeObject("")
	for i=1,g_BieYePlanting_LevelMax do
		g_BieYePlanting_Stars[i]:Hide()
	end

	--¹Ø±ÕÒýµ¼ÈÎÎñtips
	if (DataPool:Lua_IsHaveMission(1857) > 0 and DataPool:Lua_IsMissionHaveDone(1857) <= 0) or (DataPool:Lua_IsHaveMission(1858) > 0 and DataPool:Lua_IsMissionHaveDone(1858) <= 0) or (DataPool:Lua_IsHaveMission(1859) > 0 and DataPool:Lua_IsMissionHaveDone(1859) <= 0) then
		CloseFreshManGuide()	
	end
	
	this:Hide()
	--È¡Ïû¹ØÐÄ
	this:CareObject(objCared, 0, "BieYePlanting")
end

function BieYePlanting_Check_Clicked()
	if g_BieYePlanting_Type == nil or g_BieYePlanting_Type <= 0 or g_BieYePlanting_Type > g_BieYePlanting_TypeMax then
		return
	end	

	local bConfirm = BieYePlanting_Bk3_Check:GetCheck();
	if ( bConfirm == 0 ) then
		BieYePlanting_Bk3_Check:SetCheck( 0 );
		NpcShop:SetBieYePlantingComfirmDirectly( g_BieYePlanting_Type,1 );
	elseif ( bConfirm == 1 ) then
		BieYePlanting_Bk3_Check:SetCheck( 1 );
		NpcShop:SetBieYePlantingComfirmDirectly( g_BieYePlanting_Type,0 );
	end
	
end

--È·ÈÏ°´Å¥
function BieYePlanting_Buttons_Clicked()
	if g_BieYePlanting_Type == nil or g_BieYePlanting_Type <= 0 or g_BieYePlanting_Type > g_BieYePlanting_TypeMax then
		return
	end	
	if g_BieYePlanting_Index == nil or g_BieYePlanting_Index < 0 or g_BieYePlanting_Index > 1 then
		return
	end	

	--¼ÆËã²ú³öid
	if g_BieYePlanting_Select == nil then
		return
	end
	if g_BieYePlanting_Select.nIndex == nil or g_BieYePlanting_Select.nIndex <= 0 or g_BieYePlanting_Select.nIndex > table.getn(g_BieYePlanting_ItemData) then
		return
	end
	if g_BieYePlanting_Select.nSubIndex == nil or g_BieYePlanting_Select.nSubIndex <= 0 or g_BieYePlanting_Select.nSubIndex > g_BieYePlanting_LevelMax then
		return
	end	
	local	nID = g_BieYePlanting_SubItemData[g_BieYePlanting_Select.nIndex].nID[g_BieYePlanting_Select.nSubIndex]
	if nID == nil or nID <= 0 then
		return
	end
	
	-- Ôª±¦È·ÈÏ
	local bCheck = 0
	g_BieYePlanting_SecConfirm = tonumber(NpcShop:GetBieYePlantingComfirmDirectly(g_BieYePlanting_Type))
	if g_BieYePlanting_SecConfirm == 0 then
		bCheck = 1
	else
		bCheck = 0
	end

	if g_BieYePlanting_Type == 1 then
		--È·ÈÏ²Ù×÷
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnMissionBeginConfirm" )
			Set_XSCRIPT_ScriptID(891943)
			Set_XSCRIPT_Parameter(0,objCared)
			Set_XSCRIPT_Parameter(1,g_BieYePlanting_Index)
			Set_XSCRIPT_Parameter(2,nID)
			Set_XSCRIPT_Parameter(3,bCheck)-- 0Ôª±¦¹ºÂò²»ÐèÒªÈ·ÈÏ 1Ôª±¦¹ºÂòÐèÒªÈ·ÈÏ
			Set_XSCRIPT_Parameter(4,0)-- 0¹ÍÓ¶Ô°¶¡Î´È·ÈÏ 1¹ÍÓ¶Ô°¶¡È·ÈÏ
			Set_XSCRIPT_ParamCount(5)
		Send_XSCRIPT()
	elseif g_BieYePlanting_Type == 2 then
		--È·ÈÏ²Ù×÷
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnMissionBeginConfirm" )
			Set_XSCRIPT_ScriptID(891944)
			Set_XSCRIPT_Parameter(0,objCared)
			Set_XSCRIPT_Parameter(1,g_BieYePlanting_Index)
			Set_XSCRIPT_Parameter(2,nID)
			Set_XSCRIPT_Parameter(3,bCheck)-- 0Ôª±¦¹ºÂò²»ÐèÒªÈ·ÈÏ 1Ôª±¦¹ºÂòÐèÒªÈ·ÈÏ
			Set_XSCRIPT_Parameter(4,0)-- 0¹ÍÓ¶Ô°¶¡Î´È·ÈÏ 1¹ÍÓ¶Ô°¶¡È·ÈÏ
			Set_XSCRIPT_ParamCount(5)
		Send_XSCRIPT()
	elseif g_BieYePlanting_Type == 3 then
		--È·ÈÏ²Ù×÷
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "OnMissionBeginConfirm" )
			Set_XSCRIPT_ScriptID(891945)
			Set_XSCRIPT_Parameter(0,objCared)
			Set_XSCRIPT_Parameter(1,g_BieYePlanting_Index)
			Set_XSCRIPT_Parameter(2,nID)
			Set_XSCRIPT_Parameter(3,bCheck)-- 0Ôª±¦¹ºÂò²»ÐèÒªÈ·ÈÏ 1Ôª±¦¹ºÂòÐèÒªÈ·ÈÏ
			Set_XSCRIPT_Parameter(4,0)-- 0¹ÍÓ¶Ô°¶¡Î´È·ÈÏ 1¹ÍÓ¶Ô°¶¡È·ÈÏ
			Set_XSCRIPT_ParamCount(5)
		Send_XSCRIPT()
	end
	
	--¹Ø±ÕÒýµ¼ÈÎÎñtips
	if (DataPool:Lua_IsHaveMission(1857) > 0 and DataPool:Lua_IsMissionHaveDone(1857) <= 0) or (DataPool:Lua_IsHaveMission(1858) > 0 and DataPool:Lua_IsMissionHaveDone(1858) <= 0) or (DataPool:Lua_IsHaveMission(1859) > 0 and DataPool:Lua_IsMissionHaveDone(1859) <= 0) then
		CloseFreshManGuide()	
	end
end
function BieYePlanting_OnMoved()
    if "BieYePlanting" == GetFreshManGuideOwner() then --µ±±¾½çÃæshow²¢ÇÒÒýµ¼uiÖ¸Ïò±¾½çÃæ,²ÅÐèÒªÏìÓ¦
        OpenFreshManGuide(2, -1, -1, -1)
    end
end
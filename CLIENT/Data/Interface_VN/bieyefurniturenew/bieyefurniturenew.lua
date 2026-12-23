--ÉÏÐÂ¼Ò¾ß½çÃæ
local BieYeFurnitureNew_g_InnerNews = {}
local BieYeFurnitureNew_g_OuterNews = {}
local BieYeFurnitureNew_g_AllFurInfo = {}
local BieYeFurnitureNew_g_MaxType = 13
local BieYeFurnitureNew_g_FurIm = "Ach_AchIcon_Cup"
local BieYeFurnitureNew_g_FurImSet = "Ach"
local BieYeFurnitureNew_g_AllBtn = {}
local BieYeFurnitureNew_g_LeftCurSelectList = 0
local BieYeFurnitureNew_g_NPCID = -1
local BieYeFurnitureNew_g_MaxDistance = 15
local BieYeFurnitureNew_g_InType =
{
	[1] = "Màn",
	[2] = "Bàn Trong Nhà",
	[3] = "Bàn Dài",
	[4] = "Bàn Trà",
	[5] = "Ghª",
	[6] = "Ghª Trong Nhà",
	[7] = "K® Tü",
	[8] = "Bình Phong",
	[9] = "Nªn",
	[10] = "Trang SÑc",
	[11] = "Vách Ngån",
	[12] = "Thäm",
	[13] = "Báu V§t",
}
local BieYeFurnitureNew_PosName = 
{
	[0] = "Sân",
	[1] = "Nhà",
}

local BieYeFurnitureNew_g_OutType =
{
	[1] = "Bàn Ngoài Sân",
	[2] = "Ghª Ngoài Sân",
	[3] = "Su¯i Phun",
	[4] = "Tß¶ng Bình Phong",
	[5] = "Ðèn Bão",
	[6] = "Ðïnh",
	[7] = "KÏ ThÕch",
	[8] = "Cây",
	[9] = "Tr°ng tr÷t",
	[10] = "Ð° ch½i",
	[11] = "Lan Can",				
	[12] = "Hoa Cö",		
	[13] = "Quý hiªm",	
}
--=========================================================
-- ×¢²á´°¿Ú¹ØÐÄµÄËùÓÐÊÂ¼þ
--=========================================================
function BieYeFurnitureNew_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	
end

--=========================================================
-- ÔØÈë³õÊ¼»¯
--=========================================================
function BieYeFurnitureNew_OnLoad()
	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_BieYeFurnitureNew_Frame_UnifiedXPosition	= BieYeFurnitureNew_Frame : GetProperty("UnifiedXPosition");
	g_BieYeFurnitureNew_Frame_UnifiedYPosition	= BieYeFurnitureNew_Frame : GetProperty("UnifiedYPosition");
	BieYeFurnitureNew_LoadData()
end


function BieYeFurnitureNew_OnHiden()
	BieYeFurnitureNew_Close()
	BieYeFurnitureNew_FakeObject:SetFakeObject("")
end


--=========================================================
-- ÊÂ¼þ´¦Àí
--=========================================================
function BieYeFurnitureNew_OnEvent(event)
	if (event == "UI_COMMAND" and tonumber(arg0) == 20170228) then
		--BieYeFurnitureNew_LoadData()
		local npcServerId = Get_XParam_INT(0)
		BieYeFurnitureNew_g_NPCID = DataPool:GetNPCIDByServerID(npcServerId)
		if BieYeFurnitureNew_g_NPCID == -1 then
			PushDebugMessage("Dæ li®u máy chü có v¤n ð«")
			return
		end
		BieYeFurnitureNew_Open()
	elseif(event == "OBJECT_CARED_EVENT") then
		if (tonumber(arg0) ~= BieYeFurnitureNew_g_NPCID) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > BieYeFurnitureNew_g_MaxDistance) or arg1=="destroy") then
			BieYeFurnitureNew_OnHiden()
		end
	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	elseif (event == "ADJEST_UI_POS" ) then
		-- ¸üÐÂ±³°ü½çÃæÎ»ÖÃ
		BieYeFurnitureNew_Frame_On_ResetPos()

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ¸üÐÂ±³°ü½çÃæÎ»ÖÃ
		BieYeFurnitureNew_Frame_On_ResetPos()
	end
end
--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function BieYeFurnitureNew_Frame_On_ResetPos()

	BieYeFurnitureNew_Frame : SetProperty("UnifiedXPosition", g_BieYeFurnitureNew_Frame_UnifiedXPosition);
	BieYeFurnitureNew_Frame : SetProperty("UnifiedYPosition", g_BieYeFurnitureNew_Frame_UnifiedYPosition);

end

function BieYeFurnitureNew_Open()
	local nCount = 0
	for key,Value in pairs(BieYeFurnitureNew_g_AllFurInfo) do
		nCount = nCount + 1
	end
	if(nCount <= 0) then
		PushDebugMessage("#{BFYH_170306_50}")
		this:Hide()
		return
	end
	this:CareObject(BieYeFurnitureNew_g_NPCID, 1, "BieYeFurnitureNew")
	this:Show()
	BieYeFurnitureNew_FreshWindow()
	
end

function BieYeFurnitureNew_ListContentItemClick()
	local sPos,ePos = string.find(arg0, "_auto_element")
	local CurClickIndex = tonumber(string.sub(arg0, ePos + 1, -1))
	if CurClickIndex + 1 > 0 and CurClickIndex + 1~=BieYeFurnitureNew_g_LeftCurSelectList then
		--BieYeFurnitureNew_g_LeftCurSelectList =	CurClickIndex + 1
		return BieYeFurnitureNew_SetLeftButtonSelected(CurClickIndex + 1)		--ÉèÖÃÑ¡ÖÐµÄÀàÐÍ¸ßÁÁ
	else
		return
	end
end

function BieYeFurnitureNew_SetLeftButtonSelected(nIndex)
	if nIndex <= 0 then return end
	if(BieYeFurnitureNew_g_AllBtn[nIndex] == nil) then
		BieYeFurnitureNew_UpDateLables()
		BieYeFurnitureNew_UpDateFakeobject()
		return
	end
	if(BieYeFurnitureNew_g_AllBtn[nIndex].bFirstContent == 1 and BieYeFurnitureNew_g_AllBtn[nIndex + 1] ~= nil) then
		nIndex = nIndex + 1
	end
	for BtnIndex = 1,table.getn(BieYeFurnitureNew_g_AllBtn) do
		local bHigth = false
		if(BieYeFurnitureNew_g_AllBtn[BtnIndex].bFirstContent == 1) then
			if(BieYeFurnitureNew_g_AllBtn[BtnIndex].Type == BieYeFurnitureNew_g_AllBtn[nIndex].Type
			and BieYeFurnitureNew_g_AllBtn[BtnIndex].Pos == BieYeFurnitureNew_g_AllBtn[nIndex].Pos) then
				bHigth = true
			end
			BieYeFurnitureNew_g_AllBtn[BtnIndex].btn:SetCatalogButtonSelect(bHigth)
		else
			if(nIndex == BtnIndex) then
				bHigth = true
			end
			if(BieYeFurnitureNew_g_AllBtn[BtnIndex].Type == BieYeFurnitureNew_g_AllBtn[nIndex].Type
			and BieYeFurnitureNew_g_AllBtn[BtnIndex].Pos == BieYeFurnitureNew_g_AllBtn[nIndex].Pos) then
				BieYeFurnitureNew_g_AllBtn[BtnIndex].btn:Show()
			else
				BieYeFurnitureNew_g_AllBtn[BtnIndex].btn:Hide()
			end
			BieYeFurnitureNew_g_AllBtn[BtnIndex].btn:SetTextCatalogSelected(bHigth)
		end
	end
	BieYeFurnitureNew_g_LeftCurSelectList = nIndex
	BieYeFurnitureNew_Left_List:Flash()
	BieYeFurnitureNew_UpDateLables()
	BieYeFurnitureNew_UpDateFakeobject()
end

function BieYeFurnitureNew_FreshWindow()
	BieYeFurnitureNew_g_AllBtn = {}
	BieYeFurnitureNew_Left_List:CleanAllElement("BieYeFurnitureNew")
	--ÏÈÏÔÊ¾Í¥ÔºµÄ
	local bShow = 1
	for i = 1,BieYeFurnitureNew_g_MaxType do
		if(BieYeFurnitureNew_g_OuterNews[i] ~= nil) then
			BieYeFurnitureNew_AddCatalog(BieYeFurnitureNew_g_AllBtn,"#e010101#cFDEACA"..BieYeFurnitureNew_g_OutType[i],i,0)
			for j = 1,table.getn(BieYeFurnitureNew_g_OuterNews[i]) do
				local nID = BieYeFurnitureNew_g_OuterNews[i][j]
				local info = BieYeFurnitureNew_g_AllFurInfo[nID]
				BieYeFurnitureNew_AddText(BieYeFurnitureNew_g_AllBtn,info.name,i,0,nID,bShow)
			end
			bShow = 0
		end
	end
	for i = 1,BieYeFurnitureNew_g_MaxType do
		if(BieYeFurnitureNew_g_InnerNews[i] ~= nil) then
			BieYeFurnitureNew_AddCatalog(BieYeFurnitureNew_g_AllBtn,"#e010101#cFDEACA"..BieYeFurnitureNew_g_InType[i],i,1)
			for j = 1,table.getn(BieYeFurnitureNew_g_InnerNews[i]) do
				local nID = BieYeFurnitureNew_g_InnerNews[i][j]
				local info = BieYeFurnitureNew_g_AllFurInfo[nID]
				BieYeFurnitureNew_AddText(BieYeFurnitureNew_g_AllBtn,info.name,i,1,nID)
			end
		end
	end
	--BieYeFurnitureNew_Left_List:SetVertScrollbarHide()
	BieYeFurnitureNew_SetLeftButtonSelected(2)
	--BieYeFurnitureNew_Left_List:SetVertScrollbarHide()
end
--Ë¢ÐÂËùÓÐÎÄ×Ö
function BieYeFurnitureNew_UpDateLables()
	BieYeFurnitureNew_Txet1:SetText("")
	BieYeFurnitureNew_Txet2:SetText("")
	BieYeFurnitureNew_Explain:SetText("")
	if(BieYeFurnitureNew_g_LeftCurSelectList > 0) then
		local nID = BieYeFurnitureNew_g_AllBtn[BieYeFurnitureNew_g_LeftCurSelectList].id
		if(nID == 0) then
			BieYeFurnitureNew_Explain:SetText("#{BYFUR_170405_314}")
			return
		end
		local info = BieYeFurnitureNew_g_AllFurInfo[nID]
		local szName = ScriptGlobal_Format("#{BYFUR_160531_253}",BieYeFurnitureNew_PosName[info.pos],info.name)
		BieYeFurnitureNew_Txet1:SetText(szName)
		local szQuality = "#{BFYH_170209_06}"
		if(info.quality ~= 0) then
			szQuality = "#{BFYH_170209_07}"
		end
		BieYeFurnitureNew_Txet2:SetText(szQuality)
		BieYeFurnitureNew_Explain:SetText(info.tips)
	end
end

function BieYeFurnitureNew_UpDateFakeobject()
	BieYeFurnitureNew_FakeObject:SetFakeObject("")
	BieYeFurnitureNew_Mode_Text:SetText("")
	if(BieYeFurnitureNew_g_AllBtn[BieYeFurnitureNew_g_LeftCurSelectList] ~= nil) then
		local nID = BieYeFurnitureNew_g_AllBtn[BieYeFurnitureNew_g_LeftCurSelectList].id
		if(nID == 0) then
			return
		end
		local info = BieYeFurnitureNew_g_AllFurInfo[nID]
		local szComfort = ScriptGlobal_Format("#{BYFUR_160531_84}",tostring(info.comfort))
		BieYeFurniture:SetFurnitureNewsModel(nID)
		BieYeFurnitureNew_FakeObject:SetFakeObject("BieYeFurnitureNews")
		BieYeFurnitureNew_Mode_Text:SetText(szComfort)
	end
end


--Õâ¿ÉÒÔÔÚµÚÒ»´Î½ø³¡¾°µÄÊ±ºò¼ÓÔØÒ»´Î
function BieYeFurnitureNew_LoadData()
	local nIndex = 0
	local bStop = false
	BieYeFurnitureNew_g_AllFurInfo = {}
	BieYeFurnitureNew_g_OuterNews = {}
	BieYeFurnitureNew_g_InnerNews = {}
	while(bStop ~= true) do
		nIndex = nIndex + 1
		local nID,szName,Pos,Type,Quality,Comfort,Tips = BieYeFurniture:GetFurnitureNews(nIndex)
		if(nID == -1) then
			bStop = true
		else
			local Info = {}
			Info.name = szName
			Info.pos = Pos
			Info.type = Type
			Info.quality = Quality
			Info.comfort = Comfort
			Info.tips = Tips
			BieYeFurnitureNew_g_AllFurInfo[nID] = Info
			if(Pos == 0) then
				if(BieYeFurnitureNew_g_OuterNews[Type] == nil) then
					local List = {}
					table.insert(List,nID)
					BieYeFurnitureNew_g_OuterNews[Type] = List
				else
					table.insert(BieYeFurnitureNew_g_OuterNews[Type],nID)
				end
			else
				if(BieYeFurnitureNew_g_InnerNews[Type] == nil) then
					local List = {}
					table.insert(List,nID)
					BieYeFurnitureNew_g_InnerNews[Type] = List
				else
					table.insert(BieYeFurnitureNew_g_InnerNews[Type],nID)
				end
			end
		end
	end
end

--Ôö¼ÓÀàÐÍ¿Ø¼þ
function BieYeFurnitureNew_AddCatalog(BtnList,nText,nType,nPos)
	local FurBtn = {}
	local FurnitureCatalog = BieYeFurnitureNew_Left_List:AddItemElement( "BieYeFurniture", "LEFT", "BieYeFurnitureNew","" ,"")
	FurnitureCatalog:SetProperty("AchievementWindowCatalogButtonHover","AchievementHoverSection")
	FurnitureCatalog:AddTextCatalogTextAndImage(nText,BieYeFurnitureNew_g_FurIm,BieYeFurnitureNew_g_FurImSet)
	FurBtn.bFirstContent = 1
	FurBtn.btn = FurnitureCatalog
	FurBtn.Type = nType
	FurBtn.id = 0
	FurBtn.name = nText
	FurBtn.Pos = nPos
	table.insert(BtnList,FurBtn)
end

--Ôö¼Ó×ÓÀàÐÍ¿Ø¼þ
function BieYeFurnitureNew_AddText(BtnList,nText,nType,nPos,nId,bShow)
	local FurBtn = {}
	local szText = string.format("#e010101#cFDEACA%s", nText)
	local FurnitureText = BieYeFurnitureNew_Left_List:AddItemElement("BieYeFurnitureText","LEFT","BieYeFurnitureNew","","")
	FurnitureText:SetProperty("AchievementWindowButtonTextHover","AchievementHoverSection")
	FurnitureText:AddTextTextAndImage(szText,"","")
	FurnitureText:Hide()		--¸Õ¿ªÊ¼×Ó¿Ø¼þ²»¿É¼û
	if(bShow ~= nil and bShow == 1) then
		FurnitureText:Show()
	end
	FurBtn.bFirstContent = 0
	FurBtn.Type = nType
	FurBtn.btn = FurnitureText
	FurBtn.id = nId
	FurBtn.name = szText
	FurBtn.Pos = nPos
	table.insert(BtnList,FurBtn)
end
function BieYeFurnitureNew_TurnLeft(start)
	--Ïò×óÐý×ª¿ªÊ¼
	if(CEArg:GetValue("MouseButton")=="LeftButton") then
		if(start == 1) then
			BieYeFurnitureNew_FakeObject:RotateBegin(-0.3);
		--Ïò×óÐý×ª½áÊø
		else
			BieYeFurnitureNew_FakeObject:RotateEnd();
		end
	end
end

function BieYeFurnitureNew_TurnRight(start)
	--ÏòÓÒÐý×ª¿ªÊ¼
	if(CEArg:GetValue("MouseButton")=="LeftButton") then
		if(start == 1) then
			BieYeFurnitureNew_FakeObject:RotateBegin(0.3);
		--ÏòÓÒÐý×ª½áÊø
		else
			BieYeFurnitureNew_FakeObject:RotateEnd();
		end
	end
end
function BieYeFurnitureNew_Close()
	if(this:IsVisible()) then
		this:Hide()
	end
	this:CareObject(BieYeFurnitureNew_g_NPCID, 0, "BieYeFurnitureNew")
	BieYeFurnitureNew_g_NPCID = -1
	return
end






--Fetter_Detail.lua
--tinh tr§n -ràng buµc k¬ lÕi tin tÑc m£t biên
local g_Frame_UnifiedPosition
local g_Award_Group_Id = 0

local g_ListInfo_UIControl = {}
local g_tab_NowAttrInfo = {}
local g_tab_NextAttrInfo = {}
local g_tabInterests = {}
local g_Select_YingXiongId = 0
local g_ListInfo_PageIndex = 0
local g_ListInfo_MaxPageNum = 0
local g_Select_AwardIndex = 0

local g_Fetter_GroupInfo = {}
local g_Fetter_PageIndex = 0
local g_Fetter_MaxPageNum = 0

local g_GroupImage = {
	{szName="#{XZYX_200309_357}", imgBk="set:Rune_Star09 image:HerosBK4", imgName="set:Rune_Star07 image:JLZY"},		--????
	{szName="#{XZYX_200309_358}", imgBk="set:Rune_Star09 image:HerosBK3", imgName="set:Rune_Star07 image:BanYuanJun"},	--???
	{szName="#{XZYX_200309_359}", imgBk="set:Rune_Star08 image:HerosBK1", imgName="set:Rune_Star07 image:XYZK"},		--????
	{szName="#{XZYX_200309_360}", imgBk="set:Rune_Star09 image:HerosBK2", imgName="set:Rune_Star07 image:QCHC"},		--????
	{szName="#{XZYX_200309_361}", imgBk="set:Rune_Star09 image:HerosBK3", imgName="set:Rune_Star07 image:AiBieLi"},		--???
	{szName="#{XZYX_200309_362}", imgBk="set:Rune_Star09 image:HerosBK4", imgName="set:Rune_Star07 image:QBS"},			--???
	{szName="#{XZYX_200309_363}", imgBk="set:Rune_Star09 image:HerosBK2", imgName="set:Rune_Star07 image:SSDC"},		--????
	{szName="#{XZYX_200309_364}", imgBk="set:Rune_Star09 image:HerosBK3", imgName="set:Rune_Star07 image:YSY"},			--???
	{szName="#{XZYX_200309_365}", imgBk="set:Rune_Star09 image:HerosBK4", imgName="set:Rune_Star07 image:YNZJ"},		--????
	{szName="#{XZYX_200309_366}", imgBk="set:Rune_Star09 image:HerosBK3", imgName="set:Rune_Star07 image:ChiKuangRen"},	--???
	{szName="#{XZYX_200309_367}", imgBk="set:Rune_Star09 image:HerosBK2", imgName="set:Rune_Star07 image:DLDS"},		--????
	{szName="#{XZYX_200309_368}", imgBk="set:Rune_Star08 image:HerosBK1", imgName="set:Rune_Star07 image:XZLZS"},		--?????
	{szName="#{XZYX_200309_369}", imgBk="set:Rune_Star08 image:HerosBK1", imgName="set:Rune_Star07 image:WXDH"},		--????
}

local g_YingXiongLevel_Flag = {
	"set:Rune_Star01 image:JiaoBiao1",
	"set:Rune_Star01 image:JiaoBiao4",
	"set:Rune_Star01 image:JiaoBiao5",
	"set:Rune_Star01 image:JiaoBiao3",
	"set:Rune_Star01 image:JiaoBiao2",
}
--dñ thêm täi hàm s¯, có th¬ h½n næa chï có th¬ · trong này ðång kí k¸ch bän g¯c quan tâm chuy®n ki®n
function Fetter_Detail_PreLoad()
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("YINGXIONG_REDPOINT")
	this:RegisterEvent("YINGXIONG_CHANGE",false)
	this:RegisterEvent("XINGZHEN_UPDATE",false)
	this:RegisterEvent("CLOSE_XINGZHENUI_GROUP",false)
end

--thêm täi cØa s± th¶i ði¬m thuyên chuy¬n hàm s¯, thêm täi cØa s± ði®u hát th¸nh hành dùng mµt l¥n
function Fetter_Detail_OnLoad()
	g_Frame_UnifiedPosition = Fetter_Detail_Frame:GetProperty("UnifiedPosition")
	Fetter_Detail_Frame_Part2:Hide()
	g_ListInfo_UIControl = {
		{id=0,uiBk = Fetter_Detail_BonusItem_1_Frame,uiName = Fetter_Detail_BonusItem_1_Title,uiImage = Fetter_Detail_BonusItem_1_Icon, uiNum = Fetter_Detail_BonusItem_1_likability},
		{id=0,uiBk = Fetter_Detail_BonusItem_2_Frame,uiName = Fetter_Detail_BonusItem_2_Title,uiImage = Fetter_Detail_BonusItem_2_Icon, uiNum = Fetter_Detail_BonusItem_2_likability},
		{id=0,uiBk = Fetter_Detail_BonusItem_3_Frame,uiName = Fetter_Detail_BonusItem_3_Title,uiImage = Fetter_Detail_BonusItem_3_Icon, uiNum = Fetter_Detail_BonusItem_3_likability},
		{id=0,uiBk = Fetter_Detail_BonusItem_4_Frame,uiName = Fetter_Detail_BonusItem_4_Title,uiImage = Fetter_Detail_BonusItem_4_Icon, uiNum = Fetter_Detail_BonusItem_4_likability},
		{id=0,uiBk = Fetter_Detail_BonusItem_5_Frame,uiName = Fetter_Detail_BonusItem_5_Title,uiImage = Fetter_Detail_BonusItem_5_Icon, uiNum = Fetter_Detail_BonusItem_5_likability},
		{id=0,uiBk = Fetter_Detail_BonusItem_6_Frame,uiName = Fetter_Detail_BonusItem_6_Title,uiImage = Fetter_Detail_BonusItem_6_Icon, uiNum = Fetter_Detail_BonusItem_6_likability},
	}
	g_tab_NowAttrInfo = {
		{ uiAttrName=Fetter_Detail_UpFrame_DamageBuff_1_InsideDamage,uiAttrNum=Fetter_Detail_UpFrame_DamageBuff_1_InsideDamageUp},
		{ uiAttrName=Fetter_Detail_UpFrame_DamageBuff_2_InsideDamage,uiAttrNum=Fetter_Detail_UpFrame_DamageBuff_2_InsideDamageUp},
		{ uiAttrName=Fetter_Detail_UpFrame_DamageBuff_3_InsideDamage,uiAttrNum=Fetter_Detail_UpFrame_DamageBuff_3_InsideDamageUp},
	}
	g_tab_NextAttrInfo = {
		{ uiAttrName=Fetter_Detail_TotalFetter_Text3,uiAttrNum=Fetter_Detail_TotalFetter_Text3Up},
		{ uiAttrName=Fetter_Detail_TotalFetter_Text4,uiAttrNum=Fetter_Detail_TotalFetter_Text4Up},
		{ uiAttrName=Fetter_Detail_TotalFetter_Text5,uiAttrNum=Fetter_Detail_TotalFetter_Text5Up},
	}
	g_tabInterests = {
		{nId=0, uiAwardItem=Fetter_DetailInfo_HeroInfo_GiftIcon,uiAwardNum=Fetter_DetailInfo_GiftItem1_GiftInfo,uiGiveNum=Fetter_DetailInfo_GiftItem1_TotalGive1, uiGiveOver=Fetter_DetailInfo_GiftItem1_TotalGive1Over},
		{nId=0, uiAwardItem=Fetter_DetailInfo_HeroInfo_GiftIcon2,uiAwardNum=Fetter_DetailInfo_GiftItem1_GiftInfo2,uiGiveNum=Fetter_DetailInfo_GiftItem1_TotalGive2, uiGiveOver=Fetter_DetailInfo_GiftItem1_TotalGive2Over},
	}
end

--hß·ng Ñng sñ ki®n hàm s¯, ðß½ng ðång kí chuy®n ki®n phát sinh tình hình ð£c bi®t lúc ¤y thuyên chuy¬n hàm s¯
function Fetter_Detail_OnEvent(event)
	if (event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED") then
		Fetter_Detail_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
	elseif ( event == "HIDE_ON_SCENE_TRANSED" ) then
		this:Hide()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 14250001 ) then
		if Get_XParam_INT( 0 ) == 0 then 
			this:Hide()
			return
		end
		g_Award_Group_Id = Get_XParam_INT( 1 )
		Fetter_Detail_FullUpInfo()

		Fetter_Detail_Frame:SetProperty("UnifiedPosition", Variable:GetVariable("RuneStarPos") or g_Frame_UnifiedPosition)
		this:Show()
		Fetter_Detail_UpdateXingZhenRedPoint()
		Fetter_Detail_ResetTagButton()
	elseif ( event == "YINGXIONG_CHANGE" ) then
		Fetter_Detail_UpdateSelectPosition()
		if tonumber(arg0) == g_Select_YingXiongId then
			Fetter_Detail_DetailInfo_Show(g_Select_YingXiongId)
		end
	elseif ( event == "YINGXIONG_REDPOINT" ) then
		Fetter_Detail_UpdateRedPoint(arg0,arg1,arg2)
	elseif event == "XINGZHEN_UPDATE" then
		Fetter_Detail_UpdateXingZhenRedPoint()
	elseif event == "CLOSE_XINGZHENUI_GROUP" then 
		this:Hide()
	end
end

--dß¾i chï dùng ð¬ hµ tñ ð¸nh nghîa hàm s¯
function Fetter_Detail_UpdateXingZhenRedPoint()
	Fetter_Detail_Left_Buttontab01_Tips:Hide()
	Fetter_Detail_Left_Buttontab02_Tips:Hide()
	Fetter_Detail_Left_Buttontab03_Tips:Hide()
	
--	if DataPool:LuaFnHaveXingJuanToSlot() == 1 then
--		--có tinh cu¯n có th¬ ra tr§n
--		Fetter_Detail_Left_Buttontab01_Tips:Show()
--	else
--		local bHaveSkillCardToSlot = 0
--		for i = 1, 4 do
--			if DataPool:LuaFnHaveSkillCardToSlot(i) == 1 then
--				bHaveSkillCardToSlot = 1
--				break
--			end
--		end
--		if bHaveSkillCardToSlot == 1 then
--			--có kÛ nång có th¬ ra tr§n	
--			Fetter_Detail_Left_Buttontab01_Tips:Show()
--		elseif DataPool:LuaFnHaveNewXingJuan() == 1 then
--			--có Tân tinh cu¯n
--			Fetter_Detail_Left_Buttontab01_Tips:Show()
--		elseif DataPool:LuaFnHaveNewSkillCard() == 1 then
--			--có Tân kÛ nång
--			Fetter_Detail_Left_Buttontab01_Tips:Show()
--		end
--	end	
--	
--	if DataPool:LuaFnHaveXingJuanToUpgrade() == 1 then
--		--có tinh cu¯n có th¬ thång giai
--		Fetter_Detail_Left_Buttontab02_Tips:Show()
--	end
--	
--	if DataPool:LuaFnHaveXingJuanToUnLock() == 1 then	
--		--có tinh cu¯n có th¬ kích hoÕt
--		Fetter_Detail_Left_Buttontab02_Tips:Show()
--	end
--	
--	--có kÛ nång có th¬ thång c¤p
--	if DataPool:LuaFnHaveSkillCardToLevelUp() == 1 then
--		Fetter_Detail_Left_Buttontab03_Tips:Show()	
--	end
end
function Fetter_Detail_UpdateRedPoint(gift_flag,level_flag,attr_flag)
	gift_flag=tonumber(gift_flag);level_flag=tonumber(level_flag);attr_flag=tonumber(attr_flag)
	if gift_flag==1 or level_flag==1 or attr_flag==1 then 
		Fetter_Detail_Left_Buttontab04_Tips:Show()
	else
		Fetter_Detail_Left_Buttontab04_Tips:Hide()
	end
	if gift_flag==1 or level_flag==1 then 
		Fetter_Detail_Tab_Hero_RedDot:Show()
	else
		Fetter_Detail_Tab_Hero_RedDot:Hide()
	end
end
function Fetter_Detail_OnHidden()
	this:Hide()
	Fetter_Detail_DetailInfo_Hide()
end
function Fetter_Detail_ResetTagButton()
	Fetter_Detail_Left_Buttontab01:SetCheck(0)
	Fetter_Detail_Left_Buttontab02:SetCheck(0)
	Fetter_Detail_Left_Buttontab03:SetCheck(0)
	Fetter_Detail_Left_Buttontab04:SetCheck(1)
	Fetter_Detail_Tab_Hero:SetCheck(0)
	Fetter_Detail_Tab_Fetter:SetCheck(1)
end
function  Fetter_Detail_XingZhen_Clicked()
	Variable:SetVariable("RuneStarPos",  Fetter_Detail_Frame:GetProperty("UnifiedPosition"), 1)
--	LuaFnOpenXingZhen(true, 0, 0)
	PushEvent("UI_COMMAND",2021122501);
end
function  Fetter_Detail_YangCheng_Clicked()
	Variable:SetVariable("RuneStarPos",  Fetter_Detail_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenXingZhenUpgrade()
end
function  Fetter_Detail_SuiPian_Clicked()
	Variable:SetVariable("RuneStarPos",  Fetter_Detail_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenXingZhenSkill()
end
function Fetter_Detail_YingXiong_Clicked()
end
function Fetter_Detail_OpenHeroes_Clicked()
	Variable:SetVariable("RuneStarPos",  Fetter_Detail_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenXZ_Heroes" ); 		-- ???
		Set_XSCRIPT_ScriptID( 888052 );						-- ????
		Set_XSCRIPT_ParamCount( 0 );						-- ????
	Send_XSCRIPT()
end
function Fetter_Detail_OpenFetter_Clicked()
end

function Fetter_Detail_GetYingXiongLevel()
	local nHaogandu = 0
	local nMaxLevel = 0
	local nMin, nMax = DataPool:LuaFnGetXingZhen_JiBanAwardRange(g_Award_Group_Id)
	local tabInfo = {}
	tabInfo[1],tabInfo[2],tabInfo[3],tabInfo[4],tabInfo[5],tabInfo[6],tabInfo[7],tabInfo[8],tabInfo[9],tabInfo[10] = DataPool:LuaFnGetXingZhen_JiBanAwardInfo(nMin, "FJiBANIds")
	for _, nYingXiongId in pairs(tabInfo) do 
		nHaogandu = nHaogandu + DataPool:LuaFnGetXingZhen_YingXiongHaoganLevel(nYingXiongId)
		local InterestsId,nInterests1,XinJueID = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Interests")
		nMaxLevel = nMaxLevel + DataPool:LuaFnGetXingZhen_InterestsInfo(XinJueID, "MaxLevel")

	end
	return nHaogandu, nMaxLevel*50
end
function Fetter_Detail_GroupAllLevel(nAwardIndex)
	local nAllLevel = 0
	local Ids = {}
	Ids[1],Ids[2],Ids[3],Ids[4],Ids[5],Ids[6],Ids[7],Ids[8],Ids[9],Ids[10] = DataPool:LuaFnGetXingZhen_JiBanAwardInfo(nAwardIndex, "YingXiongIds")
	for i, v in pairs(Ids) do 
		nAllLevel = nAllLevel + Fetter_GetYingXiongLevel(v)
	end
	return nAllLevel
end
function Fetter_Detail_UpdateSelectPosition()
	local tabAttrInfo = {}
	local tabAttrIndex = {}
	local nNexthaogandu = 0
	local nAwardhaogandu = 0
	local nYingXiongHaogandu, nMaxhaogandu = Fetter_Detail_GetYingXiongLevel()
	-- 0c¤p  m¾i b¡t ð¥u thuµc tính
	local nMin, nMax = DataPool:LuaFnGetXingZhen_JiBanAwardRange(g_Award_Group_Id)
	local nLevel = DataPool:LuaFnGetXingZhen_JiBanAwardInfo(g_Award_Group_Id,"AddLevel")

	 if nLevel == 10  then 
		Fetter_Detail_TotalFetter_Text6:SetText("#{XZYX_200309_325}")
	else
		nNexthaogandu = DataPool:LuaFnGetXingZhen_JiBanAwardInfo(nMin+nLevel, "HaoGan")
		Fetter_Detail_TotalFetter_Text6:SetText( string.format("#c614e30kªt giao ðµ chi cùng ðÕt t¾i %s khä lînh.", nNexthaogandu) )
	end
	local nHaveRedPoint= 1
	if nHaveRedPoint == 1 then 
		Fetter_Detail_Tab_Fetter_RedDot:Show()
		Fetter_Detail_GetBonus_Btn_RedDot:Show()
	else
		Fetter_Detail_Tab_Fetter_RedDot:Hide()
		Fetter_Detail_GetBonus_Btn_RedDot:Hide()
	end
	local nIndex = 1
	if nLevel~= 0 then
		local nData1 = {"","",""}
		local nData2 = {0,0,0}
		nData1[1],nData2[1],nData1[2],nData2[2],nData1[3],nData2[3] = DataPool:LuaFnGetXingZhen_JiBanYingXiongAttr(g_Award_Group_Id,nLevel)
		for i = 1,3 do
			g_tab_NowAttrInfo[nIndex].uiAttrName:Show()
			g_tab_NowAttrInfo[nIndex].uiAttrName:SetText( string.format("#c614e30%s", "#{"..nData1[i].."}") )
			g_tab_NowAttrInfo[nIndex].uiAttrNum:Show()
			g_tab_NowAttrInfo[nIndex].uiAttrNum:SetText( string.format("#c614e30+%s", nData2[i]) )
			g_tab_NowAttrInfo[nIndex].uiAttrName:SetToolTip("")
			g_tab_NowAttrInfo[nIndex].uiAttrNum:SetToolTip("")
			if nData1[i] == "XZJC_200309_235" then 
				g_tab_NowAttrInfo[nIndex].uiAttrName:SetToolTip("#{XZYX_200309_220}")
				g_tab_NowAttrInfo[nIndex].uiAttrNum:SetToolTip("#{XZYX_200309_220}")
			end
			if nData1[i] == "XZJC_200309_236" then 
				g_tab_NowAttrInfo[nIndex].uiAttrName:SetToolTip("#{XZYX_200309_222}")
				g_tab_NowAttrInfo[nIndex].uiAttrNum:SetToolTip("#{XZYX_200309_222}")
			end
			nIndex = nIndex + 1
		end
	else
		for i = 1,3 do
			g_tab_NowAttrInfo[i].uiAttrName:Hide()
			g_tab_NowAttrInfo[i].uiAttrNum:Hide()
		end
	end
	
	nIndex = 1
	if nLevel == 0 then
		nLevel = 1
	end
	if nLevel < 10 then
		local nData1 = {"","",""}
		local nData2 = {0,0,0}
		nData1[1],nData2[1],nData1[2],nData2[2],nData1[3],nData2[3] = DataPool:LuaFnGetXingZhen_JiBanYingXiongAttr(g_Award_Group_Id,nLevel+1)
		for i = 1,3 do
			g_tab_NextAttrInfo[nIndex].uiAttrName:SetToolTip("")
			g_tab_NextAttrInfo[nIndex].uiAttrNum:SetToolTip("")
			g_tab_NextAttrInfo[nIndex].uiAttrName:Show()
			g_tab_NextAttrInfo[nIndex].uiAttrNum:Show()
			Fetter_Detail_TotalFetter_TextFull:Hide()
			g_tab_NextAttrInfo[nIndex].uiAttrName:SetText( string.format("#c614e30%s", "#{"..nData1[i].."}") )
			g_tab_NextAttrInfo[nIndex].uiAttrNum:SetText( string.format("#c614e30+%s", nData2[i]) )
			
			if nData1[i] == "XZJC_200309_235" then 
				g_tab_NextAttrInfo[nIndex].uiAttrName:SetToolTip("#{XZYX_200309_220}")
				g_tab_NextAttrInfo[nIndex].uiAttrNum:SetToolTip("#{XZYX_200309_220}")
			end
			if nData1[i] == "XZJC_200309_236" then 
				g_tab_NextAttrInfo[nIndex].uiAttrName:SetToolTip("#{XZYX_200309_222}")
			g_tab_NextAttrInfo[nIndex].uiAttrNum:SetToolTip("#{XZYX_200309_222}")
		end
		nIndex = nIndex + 1
	
		end
	
	else
		for i = 1,3 do
			g_tab_NextAttrInfo[i].uiAttrName:Hide()
			g_tab_NextAttrInfo[i].uiAttrNum:Hide()
		end
	end
	-- anh hùng häo cäm ðµ
	local tabIds = {}
	tabIds[1],tabIds[2],tabIds[3],tabIds[4],tabIds[5],tabIds[6],tabIds[7],tabIds[8],tabIds[9],tabIds[10] = DataPool:LuaFnGetXingZhen_JiBanAwardInfo(nMin, "FJiBANIds")
	nIndex = 1
	local nTotalHaogan = 0
	for i, nYingXiongId in pairs(tabIds) do 
		local nHaogandu =  DataPool:LuaFnGetXingZhen_YingXiongHaoganLevel(nYingXiongId)
		nTotalHaogan = nTotalHaogan + nHaogandu
		g_ListInfo_UIControl[nIndex].id = nYingXiongId
		g_ListInfo_UIControl[nIndex].uiNum:SetText( string.format("#c614e30kªt giao ðµ: %s#-70", nHaogandu))
		nIndex = nIndex + 1
	end
	Fetter_Detail_TotalFetter_Text1:SetText( string.format("#c614e30kªt giao ðµ chi cùng: %s",nTotalHaogan) )
	g_ListInfo_MaxPageNum = table.getn(tabIds)

end
function Fetter_Detail_PrePage_Clicked()
	if g_Fetter_PageIndex <= 1 then return end
	g_Fetter_PageIndex = g_Fetter_PageIndex -1
	Fetter_Detail_FullUpInfo()
end
function Fetter_Detail_NextPage_Clicked()
	if g_Fetter_PageIndex >= g_Fetter_MaxPageNum then return end
	g_Fetter_PageIndex = g_Fetter_PageIndex +1
	Fetter_Detail_FullUpInfo()
end

function Fetter_Detail_FullUpInfo()
	if not this:IsVisible() then 
		g_Fetter_GroupInfo = {}
		local nAllNum = 13
		local tabGroupExist = {}
		local nAllLevel = 0
		for i=1,nAllNum do 
			local nGroupId = DataPool:LuaFnGetXingZhen_JiBanAwardInfo(i, "GroupId")
			if not tabGroupExist[nGroupId] then
				nAllLevel = Fetter_Detail_GroupAllLevel(i)
				tabGroupExist[nGroupId] = 1
				local tabInfo = {}
				tabInfo.nIndex = i
				tabInfo.nGroupId = nGroupId
				tabInfo.nAllLevel = nAllLevel
				table.insert(g_Fetter_GroupInfo, tabInfo)
			end
		end
		-- table.sort(g_Fetter_GroupInfo, function(a, b)
				-- if a.nAllLevel ~= b.nAllLevel then 
					-- return a.nAllLevel>b.nAllLevel
				-- end
				-- return a.nGroupId<b.nGroupId
			-- end)
		for i, v in pairs(g_Fetter_GroupInfo) do 
			if v.nGroupId == g_Award_Group_Id then 
				g_Fetter_PageIndex = i
			end
		end

		g_Fetter_MaxPageNum = table.getn(g_Fetter_GroupInfo)
	end
	
	g_Award_Group_Id = g_Fetter_GroupInfo[g_Fetter_PageIndex].nGroupId
	Fetter_Detail_Frame_Part_LeftArrow_Btn:Enable()
	Fetter_Detail_Frame_Part_RightArrow_Btn:Enable()
	if g_Fetter_PageIndex <= 1 then 
		g_Fetter_PageIndex = 1
		Fetter_Detail_Frame_Part_LeftArrow_Btn:Disable()
	else
		local nPreGroupId = g_Fetter_GroupInfo[g_Fetter_PageIndex].nGroupId
		
		local szTipName = g_GroupImage[nPreGroupId].szName
		
		Fetter_Detail_Frame_Part_LeftArrow_Btn:SetToolTip( string.format("Xem xét ràng buµc: #G%s#Y.",szTipName) )
	end
	local nMaxPageNum = table.getn(g_GroupImage)
	if g_Fetter_PageIndex >= nMaxPageNum then 
		g_Fetter_PageIndex = nMaxPageNum
		Fetter_Detail_Frame_Part_RightArrow_Btn:Disable()
	else
		local nNextGroupId = g_Fetter_GroupInfo[g_Fetter_PageIndex].nGroupId
		local szTipName = g_GroupImage[nNextGroupId].szName
		Fetter_Detail_Frame_Part_RightArrow_Btn:SetToolTip( string.format("Xem xét ràng buµc: #G%s#Y.",szTipName) )
	end


	if g_GroupImage[g_Award_Group_Id] then 
		Fetter_Detail_Actor:SetProperty("Image", g_GroupImage[g_Award_Group_Id].imgBk)
		Fetter_Detail_Actor_HeroBK:SetProperty("Image", g_GroupImage[g_Award_Group_Id].imgName)
	end
	local nMin, nMax = DataPool:LuaFnGetXingZhen_JiBanAwardRange(g_Award_Group_Id)
	local tabIds = {}
	tabIds[1],tabIds[2],tabIds[3],tabIds[4],tabIds[5],tabIds[6],tabIds[7],tabIds[8],tabIds[9],tabIds[10] = DataPool:LuaFnGetXingZhen_JiBanAwardInfo(nMin, "FJiBANIds")
	local nIndex = 1
	for i, nYingXiongId in pairs(tabIds) do 
		g_ListInfo_UIControl[nIndex].uiBk:Show()
		g_ListInfo_UIControl[nIndex].uiName:SetText(DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Name"))
		g_ListInfo_UIControl[nIndex].uiImage:SetProperty( "Image", DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "HeadImage") );
		local nHaogandu =  DataPool:LuaFnGetXingZhen_YingXiongHaoganLevel(nYingXiongId)
		g_ListInfo_UIControl[nIndex].uiNum:SetText( string.format("#c614e30kªt giao ðµ: %s#-70", nHaogandu))

		nIndex = nIndex + 1
	end
	for i=nIndex,table.getn(g_ListInfo_UIControl) do 
		g_ListInfo_UIControl[i].uiBk:Hide()
	end

	Fetter_Detail_UpdateSelectPosition()
end

function Fetter_Detail_GetAward_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "FetterDetail_GetAward" ); 		-- ???
		Set_XSCRIPT_ScriptID( 888052 );						-- ????
		Set_XSCRIPT_Parameter( 0, g_Award_Group_Id );
		Set_XSCRIPT_ParamCount( 1 );						-- ????
	Send_XSCRIPT()
end
function Fetter_Detail_GoBack_Clicked()
	Variable:SetVariable("RuneStarPos",  Fetter_Detail_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenXZ_Fetter" ); 		-- ???
		Set_XSCRIPT_ScriptID( 888052 );						-- ????
		Set_XSCRIPT_Parameter( 0, 1 );
		Set_XSCRIPT_ParamCount( 1 );						-- ????
	Send_XSCRIPT()
end
function Fetter_Detail_YingXiong_Clicked(nIndex)
	local nMin, nMax = DataPool:LuaFnGetXingZhen_JiBanAwardRange(g_Award_Group_Id)
	local tabIds = {}
	tabIds[1],tabIds[2],tabIds[3],tabIds[4],tabIds[5],tabIds[6],tabIds[7],tabIds[8],tabIds[9],tabIds[10] = DataPool:LuaFnGetXingZhen_JiBanAwardInfo(nMin, "FJiBANIds")
	local nYingXiongId = tabIds[nIndex]
	if not nYingXiongId then return end
	Variable:SetVariable("RuneStarPos",  Fetter_Detail_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenXZ_HeDetail" ); 		-- ???
		Set_XSCRIPT_ScriptID( 888052 );						-- ????
		Set_XSCRIPT_Parameter( 0, nYingXiongId );
		Set_XSCRIPT_ParamCount( 1 );						-- ????
	Send_XSCRIPT()
end

function Fetter_Detail_HelpInfo_Clicked()
	PushEvent("UI_COMMAND",2021122801, g_Award_Group_Id)
end

--**********************************
--anh hùng k¬ lÕi tin tÑc
--**********************************
function Fetter_Detail_GetYingXiongLevel_Flag(nYingXiongLevel)
	local nIndex
	if nYingXiongLevel >= 10000 then 
		nIndex = 5
	elseif nYingXiongLevel >= 8000 then 
		nIndex = 4
	elseif nYingXiongLevel >= 5000 then 
		nIndex = 3
	elseif nYingXiongLevel >= 2000 then 
		nIndex = 2
	else
		nIndex = 1
	end
	return g_YingXiongLevel_Flag[nIndex]
end
function Fetter_Detail_ActorDetail_Clicked(nIndex)
	g_ListInfo_PageIndex = nIndex
	Fetter_DetailInfo_LeftArrow_Btn:Enable()
	Fetter_DetailInfo_RightArrow_Btn:Enable()
	if g_ListInfo_PageIndex <= 1 then 
		g_ListInfo_PageIndex = 1
		Fetter_DetailInfo_LeftArrow_Btn:Disable()
	else
		local nYingXiongId = g_ListInfo_UIControl[g_ListInfo_PageIndex].id
		local szHeroName = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Name")
		Fetter_DetailInfo_LeftArrow_Btn:SetToolTip( string.format("#YXem xét #G%s#Ytin tÑc.",szHeroName) )
	end
	if g_ListInfo_PageIndex >= g_ListInfo_MaxPageNum then 
		g_ListInfo_PageIndex = g_ListInfo_MaxPageNum
		Fetter_DetailInfo_RightArrow_Btn:Disable()
	else
		local nYingXiongId = g_ListInfo_UIControl[g_ListInfo_PageIndex].id
		local szHeroName = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Name")
		Fetter_DetailInfo_RightArrow_Btn:SetToolTip(  string.format("#YXem xét #G%s#Ytin tÑc.",szHeroName) )
	end
	local nYingXiongId = g_ListInfo_UIControl[nIndex].id
	Fetter_Detail_DetailInfo_Show(nYingXiongId)
end
function Fetter_Detail_ActorDetail_PreClick()
	if g_ListInfo_PageIndex <=1 then return end
	g_ListInfo_PageIndex = g_ListInfo_PageIndex - 1
	Fetter_Detail_ActorDetail_Clicked(g_ListInfo_PageIndex)
end
function Fetter_Detail_ActorDetail_NextClick()
	if g_ListInfo_PageIndex >= g_ListInfo_MaxPageNum then return end
	g_ListInfo_PageIndex = g_ListInfo_PageIndex + 1
	Fetter_Detail_ActorDetail_Clicked(g_ListInfo_PageIndex)
end
function Fetter_Detail_DetailInfo_Hide()
	-- bi¬u hi®n b¯i cänh vån tñ
	Fetter_Detail_UpFrame1:Show()
	Fetter_Detail_UpFrame2:Show()
	Fetter_Detail_DownFrame:Show()
	-- che d¤u k¬ lÕi tin tÑc
	Fetter_Detail_Frame_Part2:Hide()
end
function Fetter_Detail_DetailInfo_Show(nYingXiongId)
	
	-- trß¾c che d¤u b¯i cänh vån tñ
	Fetter_Detail_UpFrame1:Hide()
	Fetter_Detail_UpFrame2:Hide()
	Fetter_Detail_DownFrame:Hide()
	-- bö thêm vào k¬ lÕi tin tÑc
	Fetter_Detail_Frame_Part2:Show()
	g_Select_YingXiongId = nYingXiongId
	Fetter_DetailInfo_HeroInfo_HeroHead:SetProperty( "Image", DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "HeadImage") )
	Fetter_DetailInfo_HeroInfo_HeroName:SetText( DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Name") )
	Fetter_DetailInfo_HeroIntroduction:SetText( DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Desc") )
	local nYingXiongLevel = DataPool:LuaFnGetXingZhen_YingXiongHaoganLevel(nYingXiongId)
	-- anh hùng häo cäm ðµ
	Fetter_DetailInfo_HeroInfo_HeroIntimacy:SetText(string.format("#c614e30kªt giao ðµ: %s#-70", nYingXiongLevel))
	Fetter_DetailInfo_LikeLevel:SetProperty( "Image", Fetter_Detail_GetYingXiongLevel_Flag(nYingXiongLevel) );
	-- anh hùng ham

	local InterestsId,nInterests1,XinJueID = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Interests")
	
	local nItemId1 = DataPool:LuaFnGetXingZhen_InterestsInfo(InterestsId, "Shouli_ItemId1")
	local nItemId2 = DataPool:LuaFnGetXingZhen_InterestsInfo(nInterests1, "Shouli_ItemId1")

	local nMaxLevel = DataPool:LuaFnGetXingZhen_InterestsInfo(InterestsId, "MaxLevel")
	local nTotalGiveNum1,nTotalGiveNum2 = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId,"SongLi")

	local objAction1 = DataPool:CreateActionItemForShow(nItemId1,1)
	local objAction2 = DataPool:CreateActionItemForShow(nItemId2,1)
	g_tabInterests[1].uiAwardItem:SetActionItem(objAction1:GetID());	
	g_tabInterests[2].uiAwardItem:SetActionItem(objAction2:GetID());	
	g_tabInterests[1].uiGiveNum:SetText(string.format("#c614e30cµng nh§n quà t£ng: #c009933%s#c614e30/%s#c614e30", nTotalGiveNum1, nMaxLevel*10))
	g_tabInterests[2].uiGiveNum:SetText(string.format("#c614e30cµng nh§n quà t£ng: #c009933%s#c614e30/%s#c614e30", nTotalGiveNum2, nMaxLevel*10))	
	if nTotalGiveNum1 == nMaxLevel*10 then 
		g_tabInterests[1].uiAwardNum:Hide()
		g_tabInterests[1].uiGiveNum:Hide()
		g_tabInterests[1].uiGiveOver:Show()
	else
		g_tabInterests[1].uiGiveNum:Show()
		g_tabInterests[1].uiGiveOver:Hide()
	end
	if nTotalGiveNum2 == nMaxLevel*10 then 
		g_tabInterests[2].uiAwardNum:Hide()
		g_tabInterests[2].uiGiveNum:Hide()
		g_tabInterests[2].uiGiveOver:Show()
	else
		g_tabInterests[2].uiGiveNum:Show()
		g_tabInterests[2].uiGiveOver:Hide()
	end
	
	-- anh hùng kÛ nång
	local nSkillCardID = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "SkillIndex")
	local szSkillName = DataPool:LuaFnGetSkillCardInfo(nSkillCardID, "Name")
	local showItemId = DataPool:LuaFnGetSkillCardInfo(nSkillCardID, "showItemId")
	local showCardItemId = DataPool:LuaFnGetSkillCardInfo(nSkillCardID, "showItemId")
	local theAction = DataPool:LuaFnEnumAction(nSkillCardID,showCardItemId,"skillcard")
	Fetter_DetailInfo_HeroIntroduction2:SetActionItem(theAction:GetID())
	Fetter_DetailInfo_HeroIntroduction2Name:SetText("#L"..szSkillName)
	local nUnLocked = DataPool:LuaFnGetSkillCardInfo(nSkillCardID, "UnLocked")
	if nUnLocked == 1 then
		Fetter_DetailInfo_HeroIntroduction2_SkillLock:Hide()
		Fetter_DetailInfo_HeroIntroduction2_StepsBK:Show()
		local nLevel = DataPool:LuaFnGetSkillCardInfo(nSkillCardID, "Level")
		Fetter_DetailInfo_HeroIntroduction2_Steps:SetText(tostring(nLevel))
	else
		Fetter_DetailInfo_HeroIntroduction2_SkillLock:Show()
		Fetter_DetailInfo_HeroIntroduction2_StepsBK:Hide()
	end
	local nSceneId, nPosx, nPosz = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "NpcSceneInfo")
	local szSceneName = DataPool:GetSceneNameByID(nSceneId)
	local szNpcName = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Name")
	Fetter_DetailInfo_HeroInfo_GoToHeroesBtn:SetToolTip(string.format("Ði trß¾c #G%s(%s, %s) #Ytìm kiªm #G%s#Y.", szSceneName, nPosx, nPosz, szNpcName))
	-- anh hùng häo cäm ðµ thß·ng cho
	local nAward_MaxLevel = DataPool:LuaFnGetXingZhen_YingXiongHaoganLevel(nYingXiongId)
	local Level1 = DataPool:LuaFnGetSkillCardInfo(nSkillCardID,"Level")
	local heroID, heroRelate = DataPool:LuaFnGetSkillCardLevelNeed(nSkillCardID, Level1)
	if nAward_MaxLevel == 10000 and Level1 == 5 then 
		Fetter_DetailInfo_HeroInfo_BonusCondition2:Hide()
		Fetter_DetailInfo_HeroInfo_QuestionMark:Hide()
		Fetter_DetailInfo_HeroInfo_BonusCondition:SetText(string.format("#c614e30cùng nên danh sî kªt giao ðµ ðã ð¥y.", szSkillName))
	else
		Fetter_DetailInfo_HeroInfo_BonusCondition2:Hide()
		Fetter_DetailInfo_HeroInfo_QuestionMark:Show()
		Fetter_DetailInfo_HeroInfo_BonusCondition:SetText(string.format("#c614e30kªt giao ðµ ðÕt t¾i #c009933%s#c614e30khi, bí kÛ: #c009933%s#c614e30có th¬ thång t¾i #c009933%s#c614e30c¤p.", heroRelate, szSkillName, tostring(Level1+1)))
	end
end

function Fetter_Detail_GotoHeroes_Clicked()
	local nYingXiongId = g_Select_YingXiongId

	local szName = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "SceneName")
	local nSceneId, posx, posz = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "NpcSceneInfo")
	local curSceneID = GetSceneID();
	if curSceneID ~= nSceneId then
		local szSceneName = DataPool:GetSceneNameByID(nSceneId)
		PushDebugMessage(string.format("%s · #G%s(%s, %s) #Y, Nhanh ði %s tìm tha phäi không.", szName,szSceneName, posx, posz,szSceneName));
	else
		AutoRunToTarget(posx,posz)
		SetAutoRunTargetNPCName(szName)
	end
end
function Fetter_Detail_SelectZengLi_Clicked(nIndex)
	g_Select_AwardIndex = nIndex
	if g_Select_AwardIndex == 1 then 
		Fetter_DetailInfo_HeroInfo_GiftIcon_Mask:Show()
		Fetter_DetailInfo_HeroInfo_GiftIcon2_Mask:Hide()
	elseif g_Select_AwardIndex == 2 then 
		Fetter_DetailInfo_HeroInfo_GiftIcon_Mask:Hide()
		Fetter_DetailInfo_HeroInfo_GiftIcon2_Mask:Show()
	else
		Fetter_DetailInfo_HeroInfo_GiftIcon_Mask:Hide()
		Fetter_DetailInfo_HeroInfo_GiftIcon2_Mask:Hide()
	end
end
function Fetter_Detail_DirectZengLi_Clicked()
	local nYingXiongId = g_Select_YingXiongId
	PushEvent("UI_COMMAND",14260001,nYingXiongId,g_Select_AwardIndex)
end
function Fetter_Detail_Award_HelpInfo_Clicked()
	local nYingXiongId = g_Select_YingXiongId
	local nAward_MaxLevel = DataPool:LuaFnGetXingZhen_YingXiongAwardLevel(nYingXiongId)
	local nGroupId = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "AwardIndex")
	local nNextLevel = DataPool:LuaFnGetXingZhen_YingXiongNextAwardLevel(nGroupId, 0)
	local szInfo = "#{XZJC_202106_370}"
	while nNextLevel do 
		local scID, scLevel = DataPool:LuaFnGetXingZhen_YingXiongAwardInfo(nGroupId,nNextLevel)
		local scName = DataPool:LuaFnGetSkillCardInfo(scID, "Name")
		szInfo = szInfo..string.format("#r#c614e30    kªt giao ðµ ðªn #c009933%s#c614e30khi, có th¬ bí kÛ: #c009933%s#c614e30tång lên t¾i #c009933%s#c614e30c¤p.", nNextLevel, tostring(scName), tostring(scLevel))
		
		if nAward_MaxLevel >= nNextLevel then
			szInfo = szInfo.."#{XZYX_200309_53}"
		end
		nNextLevel = DataPool:LuaFnGetXingZhen_YingXiongNextAwardLevel(nGroupId, nNextLevel)
	end
	
	PushEvent( "UI_COMMAND",2021122605, "Fetter_Detail", szInfo, "#{XZYX_200309_383}" )
end
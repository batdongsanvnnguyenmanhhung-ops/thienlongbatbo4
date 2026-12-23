
--tôn môn thiên phú
local g_ZongMenSkill_Frame_UnifiedPosition
local g_ZongMenSkill_NormalSkillUI = {}
local g_ZongMenSkill_CoreSkillUI = {}
local g_ZongMenSkill_MaxLevel = 5 --?????????????5

local g_ZongMenSkill_SelectedId = -1
local g_ZongMenSkill_CurType = 1 --1?? 2?? 3??????
local g_ZongMenSkill_SeId = -1
local g_ZongMenSkill_CurIndex = 1
local g_ZongMenSkill_isShowEffect = 0

local g_ZongMenSkill_NewNormalSectRequiredLevel = 10
local g_ZongMenSkill_NewCoreSectRequiredLevel = 10
local g_ZongMenSkill_RequiredPlayerLevel = 10


local g_ZongMenSkill_DefaultSectName=
{
	[0] = "#{ZMTFBC_230920_10}",
	[1] = "#{ZMTFBC_230920_11}",
	[2] = "#{ZMTFBC_230920_12}",
	[3] = "#{ZMTFBC_230920_13}",
	[4] = "#{ZMTFBC_230920_14}",
}

-- local g_ZongMenSkill_CurLevelPageIndex = 1  -- tä hæu cái nút tu¥n tra kÛ nång tin tÑc ðánh d¤u hß¾ng dçn tra cÑu
function ZongMenSkill_PreLoad()
	this:RegisterEvent("TOGGLE_SECT_PAGE", true)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("UPDATE_SECT_PAGE",false)
	this:RegisterEvent("ZONGMEN_DIZILEVEL_UPDATE",false)
	this:RegisterEvent("UI_COMMAND", true)
	this:RegisterEvent("REFRESH_EQUIP", false)
	this:RegisterEvent("GEM_CONTAINER_REFRESH", false)
	this:RegisterEvent("SECT_UPDATE_COMBOLIST", false)
	this:RegisterEvent("SECT_MODIFYTOSAVE", false)
	this:RegisterEvent("CLOSE_SECT_PAGE", false)
	this:RegisterEvent("CLOSE_SKILL_BOOK",false)
end

function ZongMenSkill_GetName(index)
	-- local res,nSectName = DataPool:GetSectNameByIndex(index)
	-- if res>0 then
	-- 	return nSectName
	-- else
	return g_ZongMenSkill_DefaultSectName[index]
	-- end
end

function ZongMenSkill_InitCombo()
	 ZongMenSkill_Talent_ComboList:ComboBoxAddItem("Phß½ng án mµt",0)
	 
	ZongMenSkill_Talent_ComboList:SetText("#GPhß½ng án mµt (SÑ Døng Trung)")
end

function ZongMenSkill_ComboList_SelectChanged()



end

function ZongMenSkill_Talent_Save_Clicked()
	
	
end

function ZongMenSkill_Talent_Use_Clicked()

end

function ZongMenSkill_Talent_Share_Clicked()
	local ActionEquip = DataPool:UnEnumActionEx(1, "equip")
	if ActionEquip:GetID() ~= 0 then
		local planName, nIndex = ZongMenSkill_Talent_ComboList:GetCurrentSelect()
		local isModify = DataPool:GetSectIsModify(nIndex, 0)
		if isModify == 1 then
			PushDebugMessage("#{ZMTFBC_230920_79}")
		end
		local res = DataPool:SectCreateShareHyperLink(nIndex)
		if res == 1 and isModify ~= 1 then
			PushDebugMessage("#{ZMTFBC_230920_80}")
		end
	else
		PushDebugMessage("#{ZMTFBC_230920_18}")
	end
end

function ZongMenSkill_Talent_Edit_Clicked()
	-- local planName, nIndex = ZongMenSkill_Talent_ComboList:GetCurrentSelect()
	-- PushEvent( "OPEN_ZONGMEN_EDIT", nIndex)
end

function ZongMenSkill_OnEvent(event)
	if event == "UI_COMMAND" and (tonumber(arg0) == 998633017) then	--??????
		local selfUnionPos = Variable:GetVariable("SkillUnionPos");
		if(selfUnionPos ~= nil) then
			ZongMenSkill_Frame:SetProperty("UnifiedPosition", selfUnionPos);
		end
		
		ZongMenSkill_Open()
	elseif event == "UPDATE_SECT_PAGE" then
		g_ZongMenSkill_isShowEffect = tonumber(arg0)
		local planName, nIndex = ZongMenSkill_Talent_ComboList:GetCurrentSelect()
		DataPool:ChangeSectSelectedIndex(nIndex)
		ZongMenSkill_Update()
		if g_ZongMenSkill_CurType == 1 then
			ZongMenSkill_TalentTreeClicked(g_ZongMenSkill_CurIndex)
		elseif g_ZongMenSkill_CurType == 2 then
			ZongMenSkill_CoreTalentTreeClicked(g_ZongMenSkill_CurIndex)
		elseif g_ZongMenSkill_CurType == 3 then
			ZongMenSkill_TalentEquip_SkillClicked()
		end
	elseif event == "SECT_UPDATE_COMBOLIST" then
	elseif event == "VIEW_RESOLUTION_CHANGED" then
		ZongMenSkill_On_ResetPos()
	elseif event == "ADJEST_UI_POS" then
		ZongMenSkill_On_ResetPos()
	elseif ( event == "CLOSE_SKILL_BOOK" ) then
		ZongMenSkill_OnClose()
	elseif event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
	elseif event == "CLOSE_SECT_PAGE" then
		ZongMenSkill_OnClose()
	elseif event == "SECT_MODIFYTOSAVE" then
		if arg0 ~= nil then
			if tonumber(arg0)>=0 then
				DataPool:ChangeSectSelectedIndex(tonumber(arg0))
				ZongMenSkill_Update()
			else
				if tonumber(arg1)==0 then
					this:Hide()
				elseif tonumber(arg1)==1 then
					ZongMen_Common_Page_Switch(1)
				elseif tonumber(arg1)==2 then
					ZongMen_Action_Page_Switch(1)
				elseif tonumber(arg1)==3 then
					ZongMen_Zhenfa_Page_Switch(1)
				elseif tonumber(arg1)==4 then
					ZongMen_Life_Page_Switch(1)
				elseif tonumber(arg1)==5 then
					ZongMen_AutoAttack_Page_Switch(1)
				end
			end
		end
	elseif event == "ZONGMEN_DIZILEVEL_UPDATE" then
		if arg0 == "exp" then
			if this:IsVisible() then
				ZongMenSkill_DiZiExp_Update()
			end
		end
	elseif event == "UI_COMMAND" and (tonumber(arg0) == 998633007) then	--??????
	
		ZongMenSkill_Update()
	end
	
	if event == "REFRESH_EQUIP" and this:IsVisible() then
		local planName, nIndex = ZongMenSkill_Talent_ComboList:GetCurrentSelect()
		DataPool:ChangeSectSelectedIndex(nIndex)
		ZongMenSkill_Update()
		-- ZongMenSkill_UpdateEquip()
	end
	
	if event == "GEM_CONTAINER_REFRESH" then
		ZongMenSkill_UpdateEquip()
	end
end

function ZongMenSkill_DiZiExp_Update()
	
	local zmexp = DataPool:LuaFnGetZongMenData("ZONGMENEXP")
	
	local zmhexp = 0
	local zmlevel = DataPool:LuaFnGetZongMenData("ZONGMENLEVEL") --??Level
	local zmnexp = LuaGetDzExp(math.max(zmlevel, 1)) -- tlbb_src k3/zongmen_dw: the server needs Dj[level] for level -> level+1 (level 0 counts as 1 there)
	local zmdizistr = Player:GetData("ZONGMENDIZISTR")

	ZongMenSkill_SufferBK_Jindu:SetProgress( tonumber(zmexp), tonumber(zmnexp) )
	if zmlevel >= 50 then
		ZongMenSkill_SufferBK_Jindu:SetProgress( 10, 10 )
		ZongMenSkill_SufferBK_Jindu:SetToolTip("#{ZMDZ_230703_179}")
		ZongMenSkill_SufferText:Hide()
	else
		ZongMenSkill_SufferBK_Jindu:SetToolTip(zmexp.."/"..zmnexp)
		ZongMenSkill_SufferText:SetText(string.format("#cfff263Bän Chu kinh nghi®m: #G%s/10000",tostring(zmhexp)))
		ZongMenSkill_SufferText:Show()
	end

	ZongMenSkill_LevelText:SetText(string.format("#cfff263Ð® tØ c¤p b§c: #G%s #cfff263C¤p",tostring(zmlevel)))
end



function ZongMenSkill_Update()
	ZongMenSkill_TalentPoint1:SetText(string.format("Còn th×a tinh yªu ði¬m: #G%s", DataPool:GetSectNormalPoint()))
	ZongMenSkill_TalentPoint2:SetText(string.format("Còn th×a t¾i trån ði¬m: #G%s", DataPool:GetSectCorePoint()))
	
	local nEquipXWLevel =  DataPool:GetEquipXinWuLevel()
	
	local coreSkillCount = 100
	for i = 1,table.getn(g_ZongMenSkill_CoreSkillUI) do
		if i > coreSkillCount then
			g_ZongMenSkill_CoreSkillUI[i].CheckBtn:Hide()
		else
		
			if g_ZongMenSkill_isShowEffect == 1 and i == g_ZongMenSkill_CurIndex and g_ZongMenSkill_CurType == 2 then 
				g_ZongMenSkill_CoreSkillUI[i].Animate:Play(true)
			else
				g_ZongMenSkill_CoreSkillUI[i].Animate:Play(false)
			end
			
			
			g_ZongMenSkill_CoreSkillUI[i].CheckBtn:Show()
			local nSectId = DataPool:GetZongMenTalentCoreData(i-1,"SectId")
			local curSkillLevel, requireTalentPoint = DataPool:GetZongMenTalentCoreData(i-1,"CurLevel")
			g_ZongMenSkill_CoreSkillUI[i].NameLabel:SetText(DataPool:GetZongMenTalentCoreData(i-1,"Name"))
			
			local nSubTalentType = DataPool:GetZongMenTalentCoreData(i-1,"SubTalentType")
			local nRequiredEquipLevel = DataPool:GetZongMenTalentCoreData(i-1,"RequiredEquipLevel")

			local nLogicType = DataPool:GetZongMenTalentCoreData(i-1,"LogicType")
			local nAddSkill = DataPool:GetZongMenTalentCoreData(i-1,"AddSkill")
			g_ZongMenSkill_CoreSkillUI[i].TalentTypeIcon:Show()
			for j = 1,6 do 
				if nSubTalentType == j then
					_G["ZongMenSkill_TalentAttr"..(i+10).."_"..j]:Show()
				else
					_G["ZongMenSkill_TalentAttr"..(i+10).."_"..j]:Hide()
				end
			end
			if i == 5 then
				if Player:GetData( "LEVEL" )>=g_ZongMenSkill_NewCoreSectRequiredLevel then
					g_ZongMenSkill_CoreSkillUI[i].LevelLock:Hide()
				else
					g_ZongMenSkill_CoreSkillUI[i].LevelLock:Show()
				end
			end
			
			g_ZongMenSkill_CoreSkillUI[i].TalentLabel:SetText(tostring(curSkillLevel).."/"..tostring(g_ZongMenSkill_MaxLevel))

			g_ZongMenSkill_CoreSkillUI[i].ActionItem:SetProperty("DraggingEnabled","False")

			

			local  action =  DataPool:Lua_CreateSectInfoAction(nSectId,curSkillLevel);
			if action then
				g_ZongMenSkill_CoreSkillUI[i].ActionItem:SetProperty("DraggingEnabled","True")
				g_ZongMenSkill_CoreSkillUI[i].ActionItem:SetActionItem(action:GetID())
			end


			if nEquipXWLevel <=0 then
				--chßa trang b¸
				g_ZongMenSkill_CoreSkillUI[i].LockMask:Show()
				g_ZongMenSkill_CoreSkillUI[i].IconLockMask:Show()
			else
				if nEquipXWLevel < nRequiredEquipLevel then
					--trang b¸ giai không phù hþp kÛ nång s· nhu giäi khóa ði«u ki®n
					g_ZongMenSkill_CoreSkillUI[i].LockMask:Show()
					g_ZongMenSkill_CoreSkillUI[i].IconLockMask:Show()
				else
					g_ZongMenSkill_CoreSkillUI[i].LockMask:Hide()
					if curSkillLevel > 0 then
						g_ZongMenSkill_CoreSkillUI[i].IconLockMask:Hide()
					else
						g_ZongMenSkill_CoreSkillUI[i].IconLockMask:Show()
					end

				end
			end
		end
	end

	local normalSkillCount = 100
	for i = 1,table.getn(g_ZongMenSkill_NormalSkillUI) do
		if i > normalSkillCount then
			g_ZongMenSkill_NormalSkillUI[i].CheckBtn:Hide()
		else
			if g_ZongMenSkill_isShowEffect == 1 and i == g_ZongMenSkill_CurIndex and g_ZongMenSkill_CurType == 1 then 
				g_ZongMenSkill_NormalSkillUI[i].Animate:Play(true)
			else
				g_ZongMenSkill_NormalSkillUI[i].Animate:Play(false)
			end
			g_ZongMenSkill_NormalSkillUI[i].CheckBtn:Show()


			local nSectId = DataPool:GetZongMenTalentNormalData(i-1,"SectId")
			local curSkillLevel, requireTalentPoint = DataPool:GetZongMenTalentNormalData(i-1,"CurLevel")

			g_ZongMenSkill_NormalSkillUI[i].NameLabel:SetText(DataPool:GetZongMenTalentNormalData(i-1,"Name"))

			local nSubTalentType = DataPool:GetZongMenTalentNormalData(i-1,"SubTalentType")
			local nRequiredEquipLevel = DataPool:GetZongMenTalentNormalData(i-1,"RequiredEquipLevel")

			local nLogicType = DataPool:GetZongMenTalentNormalData(i-1,"LogicType")
			local nAddSkill = DataPool:GetZongMenTalentNormalData(i-1,"AddSkill")
			g_ZongMenSkill_NormalSkillUI[i].TalentTypeIcon:Show()
			for j = 1,6 do 
				if nSubTalentType == j then
					_G["ZongMenSkill_TalentAttr"..i.."_"..j]:Show()
				else
					_G["ZongMenSkill_TalentAttr"..i.."_"..j]:Hide()
				end
			end
			if i == 11 then
				if Player:GetData( "LEVEL" )>=g_ZongMenSkill_NewCoreSectRequiredLevel then
					g_ZongMenSkill_NormalSkillUI[i].LevelLock:Hide()
				else
					g_ZongMenSkill_NormalSkillUI[i].LevelLock:Show()
				end
			end
			g_ZongMenSkill_NormalSkillUI[i].TalentLabel:SetText(tostring(curSkillLevel).."/"..tostring(g_ZongMenSkill_MaxLevel))
			g_ZongMenSkill_NormalSkillUI[i].ActionItem:SetProperty("DraggingEnabled","False")

			local  action =  DataPool:Lua_CreateSectInfoAction(nSectId,curSkillLevel);
			if action then
				g_ZongMenSkill_NormalSkillUI[i].ActionItem:SetActionItem(action:GetID())
			end

			if nEquipXWLevel <=0 then
				--chßa trang b¸
				g_ZongMenSkill_NormalSkillUI[i].LockMask:Show()
				g_ZongMenSkill_NormalSkillUI[i].IconLockMask:Show()
			else
				if nEquipXWLevel < nRequiredEquipLevel then
					--trang b¸ giai không phù hþp kÛ nång s· nhu giäi khóa ði«u ki®n
					g_ZongMenSkill_NormalSkillUI[i].LockMask:Show()
					g_ZongMenSkill_NormalSkillUI[i].IconLockMask:Show()
				else
					g_ZongMenSkill_NormalSkillUI[i].LockMask:Hide()
					if curSkillLevel > 0 then
						g_ZongMenSkill_NormalSkillUI[i].IconLockMask:Hide()
					else
						g_ZongMenSkill_NormalSkillUI[i].IconLockMask:Show()
					end

				end
			end
		end
	end
	
	ZongMenSkill_DiZiExp_Update()
	
	ZongMenSkill_UpdateEquip()
end

function ZongMenSkill_Open()
	this:Show()
	
	-- ZongMenSkill_Talent_ShareBtn:Hide()
	-- ZongMenSkill_Talent_SaveBtn:Hide()
	--ZongMenSkill_PataBtn:Hide()
	ZongMenSkill_InitCombo()
	ZongMenSkill_Update()

	ZongMenSkill_TalentTreeClicked(1)
	
end

function ZongMenSkill_TalentInfo_Effect_Clicked()
	 PushEvent("UI_COMMAND",2021182604,g_ZongMenSkill_CurType,g_ZongMenSkill_CurIndex)
	-- 	PushDebugMessage("g_ZongMenSkill_CurIndex:"..tonumber(g_ZongMenSkill_CurIndex))
	-- PushEvent( "OPEN_ZONGMENSKILL_INFO", g_ZongMenSkill_CurType, g_ZongMenSkill_CurIndex)

end



function ZongMenSkill_TalentTreeClicked(index)
	if index<1 or index>11 then
		return
	end

	PushEvent( "CLOSE_ZONGMENSKILL_INFO")

	g_ZongMenSkill_CurType = 1
	g_ZongMenSkill_CurIndex = index

	for i = 1,table.getn(g_ZongMenSkill_CoreSkillUI) do
		g_ZongMenSkill_CoreSkillUI[i].CheckBtn:SetCheck(0)
	end
	for i = 1,table.getn(g_ZongMenSkill_NormalSkillUI) do
		g_ZongMenSkill_NormalSkillUI[i].CheckBtn:SetCheck(0)
	end
	g_ZongMenSkill_NormalSkillUI[index].CheckBtn:SetCheck(1)
	ZongMenSkill_TalentEquip_Skill:SetCheck(0)
	ZongMenSkill_TalentInfo_LevelUpPoint:Show()
	ZongMenSkill_TalentInfo_LevelUpBtn:Show()
	ZongMenSkill_TalentEquip_LevelUp:Hide()
	local color = "#cFFF263"
	g_ZongMenSkill_SelectedId = DataPool:GetZongMenTalentNormalData(index-1,"SectId")
	local nSubTalentType = DataPool:GetZongMenTalentNormalData(index-1,"SubTalentType")
	local nSectName = DataPool:GetZongMenTalentNormalData(index-1,"Name")
	local curSkillLevel, requireTalentPoint = DataPool:GetZongMenTalentNormalData(index-1,"CurLevel")

	local nRequiredEquipLevel = DataPool:GetZongMenTalentNormalData(index-1,"RequiredEquipLevel")
	ZongMenSkill_TalentInfo_LevelUpCondition:Show()
	ZongMenSkill_TalentInfo_LevelUpCondition2:Show()
	ZongMenSkill_TalentInfo_LevelUpCondition:SetText(string.format("Thång c¤p ði«u ki®n: Tr¤n phái bí trong bäo kh¯ ðÕt t¾i #G%s#cfff263giai", nRequiredEquipLevel))

	-- ZongMenSkill_TalentInfo_EffectLeftBtn:Disable()
	-- ZongMenSkill_TalentInfo_EffectRightBtn:Enable()
	-- g_ZongMenSkill_CurLevelPageIndex = curSkillLevel+1
	if curSkillLevel<=0 then
		-- ZongMenSkill_TalentInfo_EffectTitle1:Hide()
		ZongMenSkill_TalentInfo_EffectText1:Hide()
		ZongMenSkill_TalentInfo_EffectTitle1:SetText("#{ZMTF_230628_190}")
		-- g_ZongMenSkill_CurLevelPageIndex = 1
		ZongMenSkill_TalentInfo_LevelUpBtn:SetText("#{ZMTF_230628_215}")
	else
		-- ZongMenSkill_TalentInfo_EffectTitle1:Show()
		ZongMenSkill_TalentInfo_EffectText1:Show()
		ZongMenSkill_TalentInfo_EffectText1:SetText(color..Lua_GetSectDesc(index-1,curSkillLevel-1, 0))
		ZongMenSkill_TalentInfo_EffectTitle1:SetText(string.format("Trß¾c m£t c¤p b§c hi®u quä (%s c¤p)", curSkillLevel))
		ZongMenSkill_TalentInfo_LevelUpBtn:SetText("#{ZMTF_230628_129}")
	end

	if curSkillLevel >= g_ZongMenSkill_MaxLevel then
		-- ZongMenSkill_TalentInfo_EffectTitle2:Hide()
		ZongMenSkill_TalentInfo_EffectTitle2:SetText("#{ZMTF_230628_191}")
		ZongMenSkill_TalentInfo_EffectText2:Hide()
		ZongMenSkill_TalentInfo_LevelUpPoint:Hide()
		ZongMenSkill_TalentInfo_LevelUpCondition:Hide()
		ZongMenSkill_TalentInfo_LevelUpCondition2:Hide()
		-- ZongMenSkill_TalentInfo_EffectRightBtn:Disable()
	else
		-- ZongMenSkill_TalentInfo_EffectTitle2:Show()
		ZongMenSkill_TalentInfo_EffectText2:Show()
		ZongMenSkill_TalentInfo_EffectText2:SetText(color..Lua_GetSectDesc(index-1,curSkillLevel, 0))
		ZongMenSkill_TalentInfo_EffectTitle2:SetText(string.format("Tiªp theo c¤p b§c hi®u quä (%s c¤p)", curSkillLevel+1))
		ZongMenSkill_TalentInfo_LevelUpPoint:Show()
		ZongMenSkill_TalentInfo_LevelUpPoint:SetText(string.format("S· nhu tinh yªu ði¬m: #G%s", requireTalentPoint))

	end

	local  action =  DataPool:Lua_CreateSectInfoAction(g_ZongMenSkill_SelectedId,curSkillLevel);
	if action then
		ZongMenSkill_TalentInfo_EffectItem:SetActionItem(action:GetID())
	end
	-- PushDebugMessage("nSubTalentType:"..tostring(nSubTalentType))
	for j = 1,6 do 
		if nSubTalentType == j then
			_G["ZongMenSkill_TalentInfo_EffectItem_"..j]:Show()
		else
			_G["ZongMenSkill_TalentInfo_EffectItem_"..j]:Hide()
		end
	end
	ZongMenSkill_TalentInfo_EffectItemText1:SetText(nSectName)
	ZongMenSkill_TalentInfo_EffectItemText2:SetText(string.format("Trß¾c m£t c¤p b§c: #G%s/5", curSkillLevel))


end

function ZongMenSkill_CoreTalentTreeClicked(index)
	if index<1 or index>5 then
		return
	end

	PushEvent( "CLOSE_ZONGMENSKILL_INFO")

	g_ZongMenSkill_CurType = 2
	g_ZongMenSkill_CurIndex = index

	for i = 1,table.getn(g_ZongMenSkill_CoreSkillUI) do
		g_ZongMenSkill_CoreSkillUI[i].CheckBtn:SetCheck(0)
	end
	for i = 1,table.getn(g_ZongMenSkill_NormalSkillUI) do
		g_ZongMenSkill_NormalSkillUI[i].CheckBtn:SetCheck(0)
	end
	g_ZongMenSkill_CoreSkillUI[index].CheckBtn:SetCheck(1)
	ZongMenSkill_TalentEquip_Skill:SetCheck(0)
	ZongMenSkill_TalentInfo_LevelUpPoint:Show()
	ZongMenSkill_TalentInfo_LevelUpBtn:Show()
	ZongMenSkill_TalentEquip_LevelUp:Hide()
	local color = "#cFFF263"
	g_ZongMenSkill_SelectedId = DataPool:GetZongMenTalentCoreData(index-1,"SectId")
	local nSubTalentType = DataPool:GetZongMenTalentCoreData(index-1,"SubTalentType")
	local nSectName = DataPool:GetZongMenTalentCoreData(index-1,"Name")

	local curSkillLevel, requireTalentPoint = DataPool:GetZongMenTalentCoreData(index-1,"CurLevel")
	
	local nRequiredEquipLevel = DataPool:GetZongMenTalentCoreData(index-1,"RequiredEquipLevel")
	ZongMenSkill_TalentInfo_LevelUpCondition:Show()
	ZongMenSkill_TalentInfo_LevelUpCondition2:Show()
	ZongMenSkill_TalentInfo_LevelUpCondition:SetText(string.format("Thång c¤p ði«u ki®n: Tr¤n phái bí trong bäo kh¯ ðÕt t¾i #G%s#cfff263giai", nRequiredEquipLevel))
	ZongMenSkill_TalentInfo_LevelUpPoint:SetText("S· nhu t¾i trån ði¬m: #G1")

	-- ZongMenSkill_TalentInfo_EffectLeftBtn:Disable()
	-- ZongMenSkill_TalentInfo_EffectRightBtn:Enable()
	-- g_ZongMenSkill_CurLevelPageIndex = curSkillLevel+1
	if curSkillLevel<=0 then
		-- ZongMenSkill_TalentInfo_EffectTitle1:Hide()
		ZongMenSkill_TalentInfo_EffectText1:Hide()
		ZongMenSkill_TalentInfo_EffectTitle1:SetText("#{ZMTF_230628_190}")
		-- g_ZongMenSkill_CurLevelPageIndex = 1
		ZongMenSkill_TalentInfo_LevelUpBtn:SetText("#{ZMTF_230628_215}")
	else
		-- ZongMenSkill_TalentInfo_EffectTitle1:Show()
		ZongMenSkill_TalentInfo_EffectText1:Show()
		ZongMenSkill_TalentInfo_EffectText1:SetText(color..Lua_GetSectDesc(index-1,curSkillLevel-1, 1))
		ZongMenSkill_TalentInfo_EffectTitle1:SetText(string.format("Trß¾c m£t c¤p b§c hi®u quä (%s c¤p)", curSkillLevel))
		ZongMenSkill_TalentInfo_LevelUpBtn:SetText("#{ZMTF_230628_129}")
	end

	if curSkillLevel >= g_ZongMenSkill_MaxLevel then
		-- ZongMenSkill_TalentInfo_EffectTitle2:Hide()
		ZongMenSkill_TalentInfo_EffectText2:Hide()
		ZongMenSkill_TalentInfo_LevelUpPoint:Hide()
		ZongMenSkill_TalentInfo_LevelUpCondition:Hide()
		ZongMenSkill_TalentInfo_LevelUpCondition2:Hide()
		ZongMenSkill_TalentInfo_EffectTitle2:SetText("#{ZMTF_230628_191}")
		-- ZongMenSkill_TalentInfo_EffectRightBtn:Disable()
	else
		-- ZongMenSkill_TalentInfo_EffectTitle2:Show()
		ZongMenSkill_TalentInfo_EffectText2:Show()
		ZongMenSkill_TalentInfo_EffectText2:SetText(color..Lua_GetSectDesc(index-1,curSkillLevel, 1))
		ZongMenSkill_TalentInfo_EffectTitle2:SetText(string.format("Tiªp theo c¤p b§c hi®u quä (%s c¤p)", curSkillLevel+1))
	end
	

	local  action =  DataPool:Lua_CreateSectInfoAction(g_ZongMenSkill_SelectedId,curSkillLevel);
	if action then
		ZongMenSkill_TalentInfo_EffectItem:SetActionItem(action:GetID())
	end
	-- PushDebugMessage("nSubTalentType:"..tostring(nSubTalentType))
	for j = 1,6 do 
		if nSubTalentType == j then
			_G["ZongMenSkill_TalentInfo_EffectItem_"..j]:Show()
		else
			_G["ZongMenSkill_TalentInfo_EffectItem_"..j]:Hide()
		end
	end
	ZongMenSkill_TalentInfo_EffectItemText1:SetText(nSectName)
	ZongMenSkill_TalentInfo_EffectItemText2:SetText(string.format("Trß¾c m£t c¤p b§c: #G%s/5", curSkillLevel))


end

function ZongMenSkill_On_ResetPos()
	ZongMenSkill_Frame:SetProperty("UnifiedPosition", g_ZongMenSkill_Frame_UnifiedPosition)

end

function ZongMenSkill_OnHidden()
	Variable:SetVariable("SkillUnionPos", ZongMenSkill_Frame:GetProperty("UnifiedPosition"), 1)
	g_ZongMenSkill_SelectedId = -1
	g_ZongMenSkill_CurType = 1 
	g_ZongMenSkill_CurIndex = 1
	g_ZongMenSkill_isShowEffect = 0
	ZongMenSkill_Talent_ComboList:ResetList()
	-- ZongMenSkill_Talent_ComboList:SetCurrentSelect(0)
	-- DataPool:ChangeSectSelectedIndex(0)
end

function ZongMenSkill_OnClose()
	-- local nUseIndex, nSelectedIndex = DataPool:GetZMSectUsePlanIndex()
	-- if DataPool:GetSectIsModify(nSelectedIndex, 0) == 1 then
		-- ZongMenSkill_Frame:SetForce()
		-- PushEvent("SECT_LEAVE_WITHOUT_SAVE", nSelectedIndex , -1, 0)
	-- else
		this:Hide()
		
	-- end
end

--thiên phú thêm gi¶ thång c¤p
function ZongMenSkill_TalentInfo_LevelUp_Clicked()
	-- PushDebugMessage("g_ZongMenSkill_SelectedId:"..tostring(g_ZongMenSkill_SelectedId))
	-- Player:Lua_AskSectOper(0,g_ZongMenSkill_SelectedId)

	-- PushDebugMessage("1111")
	
	SectSkillLevelUp(g_ZongMenSkill_CurType,g_ZongMenSkill_CurIndex)
	ZongMenSkill_Update()
	if g_ZongMenSkill_CurType == 1 then
		ZongMenSkill_TalentTreeClicked(g_ZongMenSkill_CurIndex)
	elseif g_ZongMenSkill_CurType == 2 then
		ZongMenSkill_CoreTalentTreeClicked(g_ZongMenSkill_CurIndex)
	elseif g_ZongMenSkill_CurType == 3 then
		ZongMenSkill_TalentEquip_SkillClicked()
	end
end

--thiên phú trùng trí
function ZongMenSkill_Talent_Reset_Clicked()
	--Player: Lua_AskSectOper(2, 0)  --0 ðÕi bi¬u l¥n ð¥u tiên phát  còn c¥n l¥n thÑ hai xác nh§n

	SectSkillReset()
	-- if usedNormalPoint>=0 then
		-- local msg = ScriptGlobal_Format("#{ZMTFBC_230920_32}", usedNormalPoint, usedCorePoint)
		-- PushDebugMessage(msg)
		ZongMenSkill_Update()
	-- end
end
function SectSkillLevelUp(TB,ID)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ZongMneg" )
		Set_XSCRIPT_ScriptID( 998633 )
		Set_XSCRIPT_Parameter(0,4)
		Set_XSCRIPT_Parameter(1,TB)
		Set_XSCRIPT_Parameter(2,ID)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end
function SectSkillReset()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ZongMneg" )
		Set_XSCRIPT_ScriptID( 998633 )
		Set_XSCRIPT_Parameter(0,5)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end
--chia xë t¾i ðàm ðÕo
-- function ZongMenSkill_Talent_Share_Clicked()

-- end


--m£t khác m£t biên c¡t

--bình thß¶ng
function ZongMen_Common_Page_Switch(isConfirm)

	OpenCommonSkillPage()
	this:Hide()
	ZongMenSkill_CommonlySkill : SetCheck(0)
	ZongMenSkill_ActionSkill : SetCheck(0)
	ZongMenSkill_LifeSkill : SetCheck(0)
	ZongMenSkill_ZhenfaSkill : SetCheck(0)
	ZongMenSkill_AutoAttack:SetCheck(0)
	ZongMenSkill_ZongMenSkill:SetCheck(1)
end


--môn phái
function ZongMen_Action_Page_Switch(isConfirm)

	local menpai = Player:GetData("MEMPAI");
	if(menpai == 9) then 
		ZongMenSkill_CommonlySkill : SetCheck(0)
		ZongMenSkill_ActionSkill : SetCheck(0)
		ZongMenSkill_LifeSkill : SetCheck(0)
		ZongMenSkill_ZhenfaSkill : SetCheck(0)
		ZongMenSkill_AutoAttack:SetCheck(0)
		ZongMenSkill_ZongMenSkill:SetCheck(1)
		PushDebugMessage("Các hÕ còn không có bái nh§p môn phái.");
		return; 
	end;
	OpenSkillBook();
	this:Hide()

	ZongMenSkill_CommonlySkill : SetCheck(0)
	ZongMenSkill_ActionSkill : SetCheck(0)
	ZongMenSkill_LifeSkill : SetCheck(0)
	ZongMenSkill_ZhenfaSkill : SetCheck(0)
	ZongMenSkill_AutoAttack:SetCheck(0)
	ZongMenSkill_ZongMenSkill:SetCheck(1)
end

--tr§n pháp
function ZongMen_Zhenfa_Page_Switch(isConfirm)
	OpenZhenfaFream();
	this:Hide()
	ZongMenSkill_CommonlySkill : SetCheck(0)
	ZongMenSkill_ActionSkill : SetCheck(0)
	ZongMenSkill_LifeSkill : SetCheck(0)
	ZongMenSkill_ZhenfaSkill : SetCheck(0)
	ZongMenSkill_AutoAttack:SetCheck(0)
	ZongMenSkill_ZongMenSkill:SetCheck(1)
end

--cuµc s¯ng
function ZongMen_Life_Page_Switch(isConfirm)

	OpenLifePage();
	this:Hide()
		

	ZongMenSkill_CommonlySkill : SetCheck(0)
	ZongMenSkill_ActionSkill : SetCheck(0)
	ZongMenSkill_LifeSkill : SetCheck(0)
	ZongMenSkill_ZhenfaSkill : SetCheck(0)
	ZongMenSkill_AutoAttack:SetCheck(0)
	ZongMenSkill_ZongMenSkill:SetCheck(1)
end
--chiªn ð¤u
function ZongMen_AutoAttack_Page_Switch(isConfirm)
	local myLevel = Player:GetData("LEVEL")
	local nMenpai = Player:GetData("MEMPAI")
	if myLevel >= 10 and nMenpai ~= 9 then
		PushEvent("TRIGGER_ZIDONGZHANDOU","config")
		ActionSkill_OnClose()
		this:Hide()
	elseif myLevel < 10 then
		PushDebugMessage("#{ZDZD_200724_62}")
	else
		PushDebugMessage("#{ZDZD_200724_63}")
	end
	ZongMenSkill_CommonlySkill : SetCheck(0)
	ZongMenSkill_ActionSkill : SetCheck(0)
	ZongMenSkill_LifeSkill : SetCheck(0)
	ZongMenSkill_ZhenfaSkill : SetCheck(0)
	ZongMenSkill_AutoAttack:SetCheck(0)
	ZongMenSkill_ZongMenSkill:SetCheck(1)
	
end



function ZongMenSkill_SetTabColor()
	local selColor = "#e010101#Y";
	local noselColor = "#e010101";
	local tab = {
								[0] = ZongMenSkill_CommonlySkill,
								ZongMenSkill_ActionSkill,
								ZongMenSkill_LifeSkill,
								ZongMenSkill_ZhenfaSkill,
								ZongMenSkill_AutoAttack,
								ZongMenSkill_ZongMenSkill,
							};

	local TAB_TEXT = {
		[0] = "S½ C¤p",
		"Môn phái",
		"Cuµc s¯ng",
		"#{JBGXW_150526_215}",
		"#{ZDZD_200724_08}",
		"#{ZMTF_230628_20}",
	};
	
	tab[0]:SetText(noselColor..TAB_TEXT[0])
	tab[1]:SetText(noselColor..TAB_TEXT[1])
	tab[2]:SetText(noselColor..TAB_TEXT[2])
	tab[3]:SetText(noselColor..TAB_TEXT[3])
	tab[4]:SetText(noselColor..TAB_TEXT[4])
	tab[5]:SetText(selColor..TAB_TEXT[5])
end


function ZongMenSkill_OnLoad()
	g_ZongMenSkill_Frame_UnifiedPosition = ZongMenSkill_Frame:GetProperty("UnifiedPosition")
	ZongMenSkill_SetTabColor()
	-- ZongMenSkill_InitCombo()

	g_ZongMenSkill_CoreSkillUI = 
	{
		[1] = {
			CheckBtn = ZongMenSkill_TalentBtn11,
			ActionItem = ZongMenSkill_TalentIcon11,
			NameLabel = ZongMenSkill_TalentName11,
			TalentLabel = ZongMenSkill_TalentNum11,
			LockMask = ZongMenSkill_TalentLock11,
			IconLockMask = ZongMenSkill_TalentIconLock11,
			TalentTypeIcon = ZongMenSkill_TalentAttr11Frame,
			Animate = ZongMenSkill_TalentIconLevelUp11,
		},
		[2] = {
			CheckBtn = ZongMenSkill_TalentBtn12,
			ActionItem = ZongMenSkill_TalentIcon12,
			NameLabel = ZongMenSkill_TalentName12,
			TalentLabel = ZongMenSkill_TalentNum12,
			LockMask = ZongMenSkill_TalentLock12,
			IconLockMask = ZongMenSkill_TalentIconLock12,
			TalentTypeIcon = ZongMenSkill_TalentAttr12Frame,
			Animate = ZongMenSkill_TalentIconLevelUp12,
		},
		[3] = {
			CheckBtn = ZongMenSkill_TalentBtn13,
			ActionItem = ZongMenSkill_TalentIcon13,
			NameLabel = ZongMenSkill_TalentName13,
			TalentLabel = ZongMenSkill_TalentNum13,
			LockMask = ZongMenSkill_TalentLock13,
			IconLockMask = ZongMenSkill_TalentIconLock13,
			TalentTypeIcon = ZongMenSkill_TalentAttr13Frame,
			Animate = ZongMenSkill_TalentIconLevelUp13,
		},
		[4] = {
			CheckBtn = ZongMenSkill_TalentBtn14,
			ActionItem = ZongMenSkill_TalentIcon14,
			NameLabel = ZongMenSkill_TalentName14,
			TalentLabel = ZongMenSkill_TalentNum14,
			LockMask = ZongMenSkill_TalentLock14,
			IconLockMask = ZongMenSkill_TalentIconLock14,
			TalentTypeIcon = ZongMenSkill_TalentAttr14Frame,
			Animate = ZongMenSkill_TalentIconLevelUp14,
		},
		[5] = {
			CheckBtn = ZongMenSkill_TalentBtn16,
			ActionItem = ZongMenSkill_TalentIcon16,
			NameLabel = ZongMenSkill_TalentName16,
			TalentLabel = ZongMenSkill_TalentNum16,
			LockMask = ZongMenSkill_TalentLock16,
			IconLockMask = ZongMenSkill_TalentIconLock16,
			TalentTypeIcon = ZongMenSkill_TalentAttr16Frame,
			Animate = ZongMenSkill_TalentIconLevelUp16,
			LevelLock = ZongMenSkill_TalentLevelLock16,
		},
		
	}

	g_ZongMenSkill_NormalSkillUI =
	{
		[1] = {
			CheckBtn = ZongMenSkill_TalentBtn1,
			ActionItem = ZongMenSkill_TalentIcon1,
			NameLabel = ZongMenSkill_TalentName1,
			TalentLabel = ZongMenSkill_TalentNum1,
			LockMask = ZongMenSkill_TalentLock1,
			IconLockMask = ZongMenSkill_TalentIconLock1,
			TalentTypeIcon = ZongMenSkill_TalentAttr1Frame,
			Animate = ZongMenSkill_TalentIconLevelUp1,
		},
		[2] = {
			CheckBtn = ZongMenSkill_TalentBtn2,
			ActionItem = ZongMenSkill_TalentIcon2,
			NameLabel = ZongMenSkill_TalentName2,
			TalentLabel = ZongMenSkill_TalentNum2,
			LockMask = ZongMenSkill_TalentLock2,
			IconLockMask = ZongMenSkill_TalentIconLock2,
			TalentTypeIcon = ZongMenSkill_TalentAttr2Frame,
			Animate = ZongMenSkill_TalentIconLevelUp2,
		},
		[3] = {
			CheckBtn = ZongMenSkill_TalentBtn3,
			ActionItem = ZongMenSkill_TalentIcon3,
			NameLabel = ZongMenSkill_TalentName3,
			TalentLabel = ZongMenSkill_TalentNum3,
			LockMask = ZongMenSkill_TalentLock3,
			IconLockMask = ZongMenSkill_TalentIconLock3,
			TalentTypeIcon = ZongMenSkill_TalentAttr3Frame,
			Animate = ZongMenSkill_TalentIconLevelUp3,
		},
		[4] = {
			CheckBtn = ZongMenSkill_TalentBtn4,
			ActionItem = ZongMenSkill_TalentIcon4,
			NameLabel = ZongMenSkill_TalentName4,
			TalentLabel = ZongMenSkill_TalentNum4,
			LockMask = ZongMenSkill_TalentLock4,
			IconLockMask = ZongMenSkill_TalentIconLock4,
			TalentTypeIcon = ZongMenSkill_TalentAttr4Frame,
			Animate = ZongMenSkill_TalentIconLevelUp4,
		},
		[5] = {
			CheckBtn = ZongMenSkill_TalentBtn5,
			ActionItem = ZongMenSkill_TalentIcon5,
			NameLabel = ZongMenSkill_TalentName5,
			TalentLabel = ZongMenSkill_TalentNum5,
			LockMask = ZongMenSkill_TalentLock5,
			IconLockMask = ZongMenSkill_TalentIconLock5,
			TalentTypeIcon = ZongMenSkill_TalentAttr5Frame,
			Animate = ZongMenSkill_TalentIconLevelUp5,
		},
		[6] = {
			CheckBtn = ZongMenSkill_TalentBtn6,
			ActionItem = ZongMenSkill_TalentIcon6,
			NameLabel = ZongMenSkill_TalentName6,
			TalentLabel = ZongMenSkill_TalentNum6,
			LockMask = ZongMenSkill_TalentLock6,
			IconLockMask = ZongMenSkill_TalentIconLock6,
			TalentTypeIcon = ZongMenSkill_TalentAttr6Frame,
			Animate = ZongMenSkill_TalentIconLevelUp6,
		},
		[7] = {
			CheckBtn = ZongMenSkill_TalentBtn7,
			ActionItem = ZongMenSkill_TalentIcon7,
			NameLabel = ZongMenSkill_TalentName7,
			TalentLabel = ZongMenSkill_TalentNum7,
			LockMask = ZongMenSkill_TalentLock7,
			IconLockMask = ZongMenSkill_TalentIconLock7,
			TalentTypeIcon = ZongMenSkill_TalentAttr7Frame,
			Animate = ZongMenSkill_TalentIconLevelUp7,
		},
		[8] = {
			CheckBtn = ZongMenSkill_TalentBtn8,
			ActionItem = ZongMenSkill_TalentIcon8,
			NameLabel = ZongMenSkill_TalentName8,
			TalentLabel = ZongMenSkill_TalentNum8,
			LockMask = ZongMenSkill_TalentLock8,
			IconLockMask = ZongMenSkill_TalentIconLock8,
			TalentTypeIcon = ZongMenSkill_TalentAttr8Frame,
			Animate = ZongMenSkill_TalentIconLevelUp8,
		},
		[9] = {
			CheckBtn = ZongMenSkill_TalentBtn9,
			ActionItem = ZongMenSkill_TalentIcon9,
			NameLabel = ZongMenSkill_TalentName9,
			TalentLabel = ZongMenSkill_TalentNum9,
			LockMask = ZongMenSkill_TalentLock9,
			IconLockMask = ZongMenSkill_TalentIconLock9,
			TalentTypeIcon = ZongMenSkill_TalentAttr9Frame,
			Animate = ZongMenSkill_TalentIconLevelUp9,
		},
		[10] = {
			CheckBtn = ZongMenSkill_TalentBtn10,
			ActionItem = ZongMenSkill_TalentIcon10,
			NameLabel = ZongMenSkill_TalentName10,
			TalentLabel = ZongMenSkill_TalentNum10,
			LockMask = ZongMenSkill_TalentLock10,
			IconLockMask = ZongMenSkill_TalentIconLock10,
			TalentTypeIcon = ZongMenSkill_TalentAttr10Frame,
			Animate = ZongMenSkill_TalentIconLevelUp10,
		},
		[11] = {
			CheckBtn = ZongMenSkill_TalentBtn15,
			ActionItem = ZongMenSkill_TalentIcon15,
			NameLabel = ZongMenSkill_TalentName15,
			TalentLabel = ZongMenSkill_TalentNum15,
			LockMask = ZongMenSkill_TalentLock15,
			IconLockMask = ZongMenSkill_TalentIconLock15,
			TalentTypeIcon = ZongMenSkill_TalentAttr15Frame,
			Animate = ZongMenSkill_TalentIconLevelUp15,
			LevelLock = ZongMenSkill_TalentLevelLock15,
		},
	}


end


function ZongMenSkill_OpenPaTa()
	PushEvent("UI_COMMAND",2023093012)
end

function ZongMenSkill_TalentEquip_Clicked(flag)
	if flag == 1 then
		ZongMenSkill_TalentEquip:DoAction()
	else
		Clear_XSCRIPT()
			Set_XSCRIPT_Function_Name( "ZongMneg" )
			Set_XSCRIPT_ScriptID( 998633 )
			Set_XSCRIPT_Parameter(0,3)
			Set_XSCRIPT_ParamCount( 1 )
		Send_XSCRIPT()
	end
end

function ZongMenSkill_UpdateGemContainer()

    ---ðß½ng ngß¶i ch½i chßa h÷c ðßþc M£c trong bäo kh¯ tùy thân trao ð±i khi, trang b¸ v¸ bäo thÕch xem xét cái nút Vi bøi thái
    local gemSwitchSkillID = 278

	if Player:GetSkillInfo(gemSwitchSkillID, "learn") then
		--ZongMenSkill_TalentEquip_GemBK:Hide()
	else
		--ZongMenSkill_TalentEquip_GemRed:Hide()
		--ZongMenSkill_TalentEquip_GemGreen:Hide()
		--ZongMenSkill_TalentEquip_GemBK:Show()
		return
	end

   
end

function ZongMenSkill_TalentEquip_GemRed_Clicked()
	PushEvent("GEM_CONTAINER_CHECK", 19, 0)
end

function ZongMenSkill_TalentEquip_GemGreen_Clicked()
	PushEvent("GEM_CONTAINER_CHECK", 19, 0)
end
---xem xét 1
function ZongMenSkill_MouseEnter_RBClicked(Idnex)
	PushEvent("UI_COMMAND", 1160592452,2,Idnex)
end
---xem xét 2
function ZongMenSkill_MouseEnter_RRClicked(Idnex)
	PushEvent("UI_COMMAND", 1160592452,1,Idnex)
end
---xem xét 3
function ZongMenSkill_MouseEnter_SkClicked(Idnex)
	PushEvent("UI_COMMAND", 1160592452,3,Idnex)
end
---xem xét 4
function ZongMenSkill_MouseEnter_Skxlicked(Idnex)
-- PushEvent("UI_COMMAND",2021182604,g_ZongMenSkill_CurType,g_ZongMenSkill_CurIndex)
	PushEvent("UI_COMMAND", 1160592452,g_ZongMenSkill_CurType,g_ZongMenSkill_CurIndex)
end
--hüy bö
function ZongMenSkill_ItemMouseLeave()
	PushEvent("UI_COMMAND", 1160592452,0,0)
end
function ZongMenSkill_Can_SwitchGem(gem_con_index, equip_point)

    --nh§n ðßþc trang b¸ thßþng bäo thÕch
    local equipTypeList = {}
    local isHaveEquip, gemIndex1, gemIndex2, gemIndex3, gemIndex4 = LifeAbility:SplitWearedEquipGem(equip_point)
    local gemIndexList  = {}
    gemIndexList[1] = gemIndex1
    gemIndexList[2] = gemIndex2
    gemIndexList[3] = gemIndex3
    gemIndexList[4] = gemIndex4
    if isHaveEquip == 1 then
        for i = 1, 4 do
            if gemIndexList[i] > 0 then
                equipTypeList[i] = SelfEquip_GetGemTypeByIndex(gemIndexList[i])
            else
                equipTypeList[i] = -1
            end
        end
    else
        --không có trang b¸
        return 0
    end

    --tiªp theo nh§n ðßþc trang b¸ v¸ thßþng bäo thÕch loÕi hình
    local gemConTypeList = {}
    local bHaveGemCon = 0	--?????????
    LifeAbility:GemContainer_Update()
    for i = 1, 4 do
        local nItemID, tmpGemType
        nItemID, _, tmpGemType = LifeAbility:GetGemContainer_Gem(gem_con_index, i - 1)
        if nItemID ~= -1 then
            gemConTypeList[i] = tmpGemType
            bHaveGemCon = 1
        else
            gemConTypeList[i] = -1
        end
    end

    if bHaveGemCon == 0 then
        return 0
    end

    --phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
    for i = 1, 4 do
        --nªu trang b¸ v¸ thßþng có bäo thÕch
        if gemConTypeList[i] > 0 then
            --phán ðoán trang b¸ v¸ thßþng t¤t cä bäo thÕch ð¯i Ñng ðích mßu ti«n trang b¸ thßþng kh±ng v¸ hay không ð«u t°n tÕi bäo thÕch
            if equipTypeList[i] <= 0 then
                return 0
            end
            equipTypeList[i] = gemConTypeList[i]
        end
    end

    --- phán ðoán trao ð±i sau, trß¾c m£t trang b¸ ti«n ba kh±ng hay không s¨ xu¤t hi®n ð°ng loÕi hình bäo thÕch
    if equipTypeList[1] > 0 then
        if equipTypeList[1] == equipTypeList[2] or equipTypeList[1] == equipTypeList[3] then
            return 0
        end
    end

    if equipTypeList[2] > 0 then
        if equipTypeList[1] == equipTypeList[2] or equipTypeList[2] == equipTypeList[3] then
            return 0
        end
    end

    if equipTypeList[3] > 0 then
        if equipTypeList[1] == equipTypeList[3] or equipTypeList[2] == equipTypeList[3] then
            return 0
        end
    end

    return 1
end

function ZongMenSkill_UpdateEquip()
	ZongMenSkill_TalentEquip:SetActionItem(-1)
	local ActionEquip = DataPool:UnEnumActionEx(1, "equip")
	if ActionEquip:GetID() ~= 0 then
		ZongMenSkill_TalentEquip:SetActionItem(ActionEquip:GetID())
	else
		ZongMenSkill_TalentEquip:SetActionItem(-1)
	end
	ZongMenSkill_UpdateGemContainer()
	
	-- PushDebugMessage( "ActionEquip:"..tostring(ActionEquip:GetID()))
	--trang b¸ s· mang kÛ nång näy sinh cái m¾i
	local nSectId, nLogicType, nAddSkill, nSectLevel, nName, nSubTalentType = DataPool:GetSectEquipSkill()
	--PushDebugMessage( "nSectLevel:"..tostring(nSectLevel))
	ZongMenSkill_TalentEquip_SkillIconLevelUp:Play(false)
	-- if ActionEquip:GetID() > 0 then
	-- ZongMenSkill_TalentEquip_SkillName:Show()
	ZongMenSkill_TalentEquip_SkillNum:Show()
	ZongMenSkill_TalentEquip_SkillName:SetText(nName)
	ZongMenSkill_TalentEquip_SkillNum:SetText(tostring(nSectLevel).."/"..tostring(g_ZongMenSkill_MaxLevel))
	for j = 1,6 do 
		if nSubTalentType == j then
			_G["ZongMenSkill_TalentEquip_Skill_"..j]:Show()
		else
			_G["ZongMenSkill_TalentEquip_Skill_"..j]:Hide()
		end
	end
	if nLogicType == 5 and nSectLevel>0 and ActionEquip:GetID() > 0 then
		
		local nSumSkill = GetActionNum("skill")
	
		for j=1, nSumSkill do
			local theAction = EnumAction(j-1, "skill")
			
			if theAction:GetDefineID() == nAddSkill then	
			
				ZongMenSkill_TalentEquip_SkillIcon:SetProperty("DraggingEnabled","True")
				ZongMenSkill_TalentEquip_SkillIcon:SetActionItem(theAction:GetID())
			
			end
		end
	else
		local  action =  DataPool:Lua_CreateSectInfoAction(nSectId,nSectLevel);
		if action then
			ZongMenSkill_TalentEquip_SkillIcon:SetActionItem(action:GetID())
		end
	end

	if ActionEquip:GetID() > 0 then
		ZongMenSkill_TalentEquip_SkillIconLock:Hide()
		ZongMenSkill_TalentEquip_SkillLock:Hide()
	else
		ZongMenSkill_TalentEquip_SkillIconLock:Show()
		ZongMenSkill_TalentEquip_SkillLock:Show()
	end
	-- else	
	-- 	ZongMenSkill_TalentEquip_SkillIcon:SetActionItem(-1)
	-- 	ZongMenSkill_TalentEquip_SkillName:Hide()
	-- 	ZongMenSkill_TalentEquip_SkillNum:Hide()
	-- 	for j = 1,6 do 
	-- 		_G["ZongMenSkill_TalentEquip_Skill_"..j]:Hide()
	-- 	end
	-- end

	if g_ZongMenSkill_CurType == 3 then
		ZongMenSkill_TalentEquip_SkillClicked()
	end


end

function ZongMenSkill_TalentEquip_SkillClicked()
	
	-- PushEvent( "CLOSE_ZONGMENSKILL_INFO")

	g_ZongMenSkill_CurType = 3

	for i = 1,table.getn(g_ZongMenSkill_CoreSkillUI) do
		g_ZongMenSkill_CoreSkillUI[i].CheckBtn:SetCheck(0)
	end
	for i = 1,table.getn(g_ZongMenSkill_NormalSkillUI) do
		g_ZongMenSkill_NormalSkillUI[i].CheckBtn:SetCheck(0)
	end
	ZongMenSkill_TalentEquip_Skill:SetCheck(1)
	local nSectId, nLogicType, nAddSkill, nSectLevel, nName, nSubTalentType = DataPool:GetSectEquipSkill()
	g_ZongMenSkill_SelectedId = nSectId
	local ActionEquip = DataPool:UnEnumActionEx(1, "equip")

	-- if ActionEquip:GetID() > 0 then
	
	local color = "#cFFF263"

	-- ZongMenSkill_TalentInfo_EffectLeftBtn:Disable()
	-- ZongMenSkill_TalentInfo_EffectRightBtn:Enable()
	-- g_ZongMenSkill_CurLevelPageIndex = nSectLevel+1

	if nSectLevel<=0 then
		-- ZongMenSkill_TalentInfo_EffectTitle1:Hide()
		ZongMenSkill_TalentInfo_EffectText1:Hide()
		ZongMenSkill_TalentInfo_EffectTitle1:SetText("#{XWXT_230825_30}")
		-- g_ZongMenSkill_CurLevelPageIndex = 1
	else
		-- ZongMenSkill_TalentInfo_EffectTitle1:Show()
		ZongMenSkill_TalentInfo_EffectText1:Show()
		ZongMenSkill_TalentInfo_EffectText1:SetText(color..Lua_GetSectDesc(0,nSectLevel-1, 2,nSectId))
		ZongMenSkill_TalentInfo_EffectTitle1:SetText(string.format("Trß¾c m£t c¤p b§c hi®u quä (%s c¤p)", nSectLevel))
	
	end

	if nSectLevel >= g_ZongMenSkill_MaxLevel then
		-- ZongMenSkill_TalentInfo_EffectTitle2:Hide()
		ZongMenSkill_TalentInfo_EffectText2:Hide()
		ZongMenSkill_TalentInfo_EffectTitle2:SetText("#{ZMTF_230628_191}")
		-- ZongMenSkill_TalentInfo_EffectRightBtn:Disable()
	
	else
		-- ZongMenSkill_TalentInfo_EffectTitle2:Show()
		ZongMenSkill_TalentInfo_EffectText2:Show()
		ZongMenSkill_TalentInfo_EffectText2:SetText(color..Lua_GetSectDesc(0,nSectLevel, 2,nSectId))
		ZongMenSkill_TalentInfo_EffectTitle2:SetText(string.format("Tiªp theo c¤p b§c hi®u quä (%s c¤p)", nSectLevel+1))
	end
	local  action =  DataPool:Lua_CreateSectInfoAction(nSectId,nSectLevel);
	if action then
		ZongMenSkill_TalentInfo_EffectItem:SetActionItem(action:GetID())
	end
	for j = 1,6 do 
		if nSubTalentType == j then
			_G["ZongMenSkill_TalentInfo_EffectItem_"..j]:Show()
		else
			_G["ZongMenSkill_TalentInfo_EffectItem_"..j]:Hide()
		end
	end
	ZongMenSkill_TalentInfo_EffectItemText1:SetText(nName)
	ZongMenSkill_TalentInfo_EffectItemText2:SetText(string.format("Trß¾c m£t c¤p b§c: #G%s/5", nSectLevel))
	-- ZongMenSkill_TalentInfo_LevelUpCondition:SetText("#{XWXT_230825_130}")
	-- else
	-- 	ZongMenSkill_TalentInfo_EffectItem:SetActionItem(-1)
	-- 	for j = 1,6 do 
	-- 		_G["ZongMenSkill_TalentInfo_EffectItem_"..j]:Hide()
	-- 	end
	-- 	ZongMenSkill_TalentInfo_EffectItemText1:SetText("")
	-- 	ZongMenSkill_TalentInfo_EffectItemText2:SetText("")

	-- 	ZongMenSkill_TalentInfo_EffectTitle1:Hide()
	-- 	ZongMenSkill_TalentInfo_EffectText1:Hide()

	-- 	ZongMenSkill_TalentInfo_EffectTitle2:Hide()
	-- 	ZongMenSkill_TalentInfo_EffectText2:Hide()

	-- 	--thång c¤p tuy®t h÷c cái nút tÕm th¶i không che d¤u  thí nghi®m dùng
		
	-- end
	ZongMenSkill_TalentEquip_LevelUp:Show()
	ZongMenSkill_TalentInfo_LevelUpPoint:Hide()
	ZongMenSkill_TalentInfo_LevelUpBtn:Hide()
	ZongMenSkill_TalentInfo_LevelUpCondition:Hide()
	ZongMenSkill_TalentInfo_LevelUpCondition2:Hide()
end

function ZongMenSkill_SufferHelp_Clicked()
	PushEvent("OPEN_SWEEPPAGE_QUEST", "ZongMenSkill_SufferHelp")
end
function GetSectEquipMenPai()
	local menpai = Player:GetData("MEMPAI");
	local nDat = {1,1,1,1,0,1,1,0,0,0,0,0,0,0,0,0,0}
	return nDat[menpai+1]
end	
function Lua_GetSectDesc(Idex,Level,IDx,nSectId)
	local ID = 0
	if IDx == 0 then
		ID = DataPool:GetZongMenTalentNormalData(Idex,"SectId")
	elseif IDx == 1 then
		ID = DataPool:GetZongMenTalentCoreData(Idex,"SectId")
	elseif IDx == 2 then
		--local nData = g_Talent_Info[menpai][1]
		ID = nSectId
	end
	if Level > 5 then
		Level = 5
	end
	local nLestTseid,szLevelDes = DataPool:Lua_GetSectDesc(ID,Level)
	local nDATE = Split(szLevelDes,";")
	local nTab = table.getn(nDATE) 
	local nTeb = ""
	if nTab == 2 then
		nTeb = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]))
	elseif nTab == 3 then
		nTeb = string.format(nLestTseid,tonumber(nDATE[1]),tonumber(nDATE[2]),tonumber(nDATE[3]))
	else
		nTeb = string.format(nLestTseid,tonumber(nDATE[1]))
	end
	return nTeb
end

function LuaGetDzExp(Levle)
	local Dj ={500,540,590,660,750,840,950,1070,1200,1330,1480,1640,1810,1980,2170,2360,2560,2770,2990,3210,3440,3680,3930,4180,4450,4710,4990,5270,5560,5850,6160,6460,6780,7100,7430,7760,8100,8450,8800,9160,9520,9890,10260,10640,11030,11420,11820,12230,12630,0,} -- tlbb_src k3/zongmen_dw: 43..49 x10 like the server
	return  Dj[Levle]
end
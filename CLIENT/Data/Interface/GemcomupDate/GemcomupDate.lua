--****************************
--Ðiêu vån hóa giäi
--****************************
local MAX_OBJ_DISTANCE = 3.0
local g_CaredNpc = -1

--trang b¸ · tay nãi trung v¸ trí
local g_GemcomupDate_Item = -1

local g_GemcomupDate_Frame_UnifiedPosition;

local g_GemcomupDate_Space = {}

local g_GemcomupDate_Selected = 0

local g_GemcomupDate_SubSel = 0

local g_npcObjId = -1
--=========================================================
-- ðång kí cØa s± quan tâm t¤t cä sñ ki®n
--=========================================================
function GemcomupDate_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_GEM_LEVELUP")
	this:RegisterEvent("GEM_LEVELUP_UPDATE_UI")
	this:RegisterEvent("OBJECT_CARED_EVENT",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("RESUME_ENCHASE_GEM_EX",false)
	
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	--nguyên bäo
	this:RegisterEvent("UPDATE_YUANBAO");
	--hóa giäi xác nh§n
	this:RegisterEvent("SURE_GEM_LEVELUP");
end

--=========================================================
-- täi nh§p m¾i b¡t ð¥u hoá
--=========================================================
function GemcomupDate_OnLoad()
	g_GemcomupDate_Item = -1

	g_GemcomupDate_Frame_UnifiedPosition=GemcomupDate_Frame:GetProperty("UnifiedPosition");
	g_GemcomupDate_Space={
	GemcomupDate_Space1,
	GemcomupDate_Space2,
	GemcomupDate_Space3,
	GemcomupDate_Space4
	}
end

--=========================================================
-- sñ ki®n xØ lý
--=========================================================
function GemcomupDate_OnEvent(event)
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 201408140) then

		local GemUnionPos = Variable:GetVariable("GemUnionPos");
		if(GemUnionPos ~= nil) then
		  GemcomupDate_Frame:SetProperty("UnifiedPosition", GemUnionPos);
		end
		GemcomupDate_FenYe6:SetCheck(1)
		
	
		GemcomupDate_YuanBaoPay_Button:SetCheck(0);
		
		GemcomupDate_Clear()
		GemcomupDate_UpdateBasic()
		this:Show()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201408141 and this:IsVisible()) then
		--näy sinh cái m¾i
		local itemPos = Get_XParam_INT( 0 )
		local gem_Index = Get_XParam_INT( 1 )
		local gem_subIndex = Get_XParam_INT( 2 )
		GemcomupDate_Update(itemPos)
		GemcomupDate_SelectedTwo(gem_Index,gem_subIndex)
	elseif (event == "OBJECT_CARED_EVENT" and this:IsVisible()) then
		if (tonumber(arg0) ~= g_CaredNpc) then
			return
		end
		if ((arg1 == "distance" and tonumber(arg2) > MAX_OBJ_DISTANCE) or arg1=="destroy") then
			GemcomupDate_Close()
		end

	elseif (event == "UI_COMMAND" and tonumber(arg0) == 201107281 ) and this:IsVisible() then
		if arg1 ~= nil then
			GemcomupDate_Update(arg1)
			GemcomupDate_UpdateBasic()
		end
	elseif (event == "GEM_LEVELUP_UPDATE_UI" and this:IsVisible() ) then
		GemcomupDate_Mjingshi_Button:SetCheck(0)
		GemcomupDate_Jingshi_Button:SetCheck(0)	
		if g_GemcomupDate_SubSel == 1 then
			GemcomupDate_Mjingshi_Button:SetCheck(1)
		end
		if g_GemcomupDate_SubSel == 2 then
			GemcomupDate_Jingshi_Button:SetCheck(1)	
		end
	elseif (event == "RESUME_ENCHASE_GEM_EX" and this:IsVisible()) then
		if (arg0 ~= nil) then
			GemcomupDate_Resume_GemInfo()
			GemcomupDate_UpdateBasic()
		end
	--na túm
	elseif (event == "ADJEST_UI_POS" ) then
		GemcomupDate_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		GemcomupDate_Frame_On_ResetPos()
	--nguyên bäo
	elseif (event == "UPDATE_YUANBAO" and this:IsVisible()) then
		GemcomupDate_UpdateBasic()
	end
end

--=========================================================
-- ð±i m¾i c½ bän bi¬u hi®n tin tÑc
--=========================================================
function GemcomupDate_UpdateBasic()
	GemcomupDate_SelfYuanbao:SetText(tostring(Player:GetData("YUANBAO")));
end

--=========================================================
-- trùng trí m£t biên
--=========================================================
function GemcomupDate_Clear()
	if g_GemcomupDate_Item ~= -1 then
		GemcomupDate_Special_Button:SetActionItem(-1)
		LifeAbility:Lock_Packet_Item(g_GemcomupDate_Item, 0)

		g_GemcomupDate_Item = -1
		GemcomupDate_Mjingshi_Button:Hide()
		GemcomupDate_Mjingshi_TXT:Hide()
		GemcomupDate_Jingshi_TXT:Hide()
		GemcomupDate_Jingshi_Button:Hide()
	end
	for i=1,4 do
		g_GemcomupDate_Space[i]:SetActionItem(-1)
		g_GemcomupDate_Space[i]:SetProperty( "BackImage", "" )
	end
--	GemcomupDate_UpdateBasic()
	GemcomupDate_Mjingshi_Button:Hide()
	GemcomupDate_Mjingshi_TXT:Hide()
	GemcomupDate_Jingshi_Button:Hide()
	GemcomupDate_Jingshi_TXT:Hide()

	GemcomupDate_NeedYuanbao:SetText("")
	g_GemcomupDate_SubSel = 0
	GemcomupDate_OK:Disable()
end

function GemcomupDate_OnHidden()
	GemcomupDate_Clear()
end

--- phán ðoán hay không là ti«n biªu bäo thÕch. N½i này sØ døng có ði«u, so sánh ðän ðau|yêu phán ðoán phß½ng pháp, chính là tên bên trong hay không có"·thông"
function GemcomupDate_IsLiJinGem( nGemID )
    if nGemID == -1 then
        return 0
    end

    local gemName = DoubleGem:GetGemNamebyID( nGemID )
    if gemName == nil or gemName == "" then
        return 0
    end
		local specStr = "·ti«n lãi"
    local sPos, ePos = string.find( gemName, specStr )
    if sPos == nil or ePos == nil then
        return 0
    end
    return 1
end

function GemcomupDate_SelectedTwo(gem_Index, subIndex)
	if gem_Index < 1 or gem_Index > 4 then return end
	if subIndex < 0 or subIndex > 2 then return end--[0 1 2]

	if g_GemcomupDate_Item==-1 then
		return
	end
	if g_GemcomupDate_Space[gem_Index]:GetActionItem() == -1 then
		PushDebugMessage("#{BSSJ_140816_18}")
		return
	end
	--trang phøc m¯t bäo thÕch
	local nGemType, nGemSubIndex = PlayerPackage : GetEquip_GemTypeSubindex(g_GemcomupDate_Item,gem_Index-1)
	if nGemType==31 or nGemType==32 or nGemType==33 then
		PushDebugMessage("#{BSSJ_140816_19}")
		return
	end
	--minh tinh thÕch
	if PlayerPackage:IsDoubleGembyID(nGemID)==1 then
		--b·i vì ti«n lãi minh tinh thÕch GemIndexvi cùng, không th¬ theo GemIndext¾i ra theo bäo thÕch c¤p b§c, cho nên, chï có th¬ cån cÑ bäo thÕch hay không · GemLevelup. Txttrung có nµi dung, ðªn phán ðoán hay không có th¬ thång c¤p
		local nextGemID,nextGemYB,nextGemID2,nextGemYB2=PlayerPackage:GetGemLevelupTBInfo(nGemID)
		if nextGemID>0 and nextGemID2>0 then
			if subIndex==2 then
				GemcomupDate_Mjingshi_Button:Show()
				GemcomupDate_Mjingshi_TXT:Show()
				GemcomupDate_Mjingshi_Button:SetCheck(0)
				GemcomupDate_Jingshi_TXT:Show()
				GemcomupDate_Jingshi_Button:Show()
				GemcomupDate_Jingshi_Button:SetCheck(1)
				g_GemcomupDate_SubSel=2
			else
				GemcomupDate_Mjingshi_Button:Show()
				GemcomupDate_Mjingshi_TXT:Show()
				GemcomupDate_Mjingshi_Button:SetCheck(1)
				GemcomupDate_Jingshi_TXT:Show()
				GemcomupDate_Jingshi_Button:Show()
				GemcomupDate_Jingshi_Button:SetCheck(0)
				g_GemcomupDate_SubSel=1
			end
		elseif nextGemID>0 then
			GemcomupDate_Mjingshi_Button:Show()
			GemcomupDate_Mjingshi_TXT:Show()
			GemcomupDate_Mjingshi_Button:SetCheck(1)
			GemcomupDate_Jingshi_TXT:Show()
			GemcomupDate_Jingshi_Button:Show()
			GemcomupDate_Jingshi_Button:SetCheck(0)
			g_GemcomupDate_SubSel=1
		elseif nextGemID2>0 then
			GemcomupDate_Mjingshi_Button:Show()
			GemcomupDate_Mjingshi_TXT:Show()
			GemcomupDate_Mjingshi_Button:SetCheck(0)
			GemcomupDate_Jingshi_TXT:Show()
			GemcomupDate_Jingshi_Button:Show()
			GemcomupDate_Jingshi_Button:SetCheck(1)
			g_GemcomupDate_SubSel=2
		else
			GemcomupDate_Mjingshi_Button:Hide()
			GemcomupDate_Mjingshi_TXT:Hide()
			GemcomupDate_Jingshi_TXT:Hide()
			GemcomupDate_Jingshi_Button:Hide()
--			PushDebugMessage("#{BSSJ_140816_22}")
			g_GemcomupDate_SubSel=0
			return
		end
	else
		GemcomupDate_Mjingshi_Button:Hide()
		GemcomupDate_Mjingshi_TXT:Hide()
		GemcomupDate_Jingshi_TXT:Hide()
		GemcomupDate_Jingshi_Button:Hide()
		--cûng không c¤p b§c phán ðoán, trong ngoài tìm ðßþc cho dù có th¬ thång c¤p
		local nextGemID,nextGemYB,nextGemID2,nextGemYB2=PlayerPackage:GetGemLevelupTBInfo(nGemID)
		if nextGemID<=0 then
--			PushDebugMessage( "#{BSSJ_140816_23}" )
			return
		end
	end
	g_GemcomupDate_Selected = gem_Index
	--selected Gem
	for i=1,4 do
		if i==g_GemcomupDate_Selected then
			g_GemcomupDate_Space[i]:SetPushed(1)
		else
			g_GemcomupDate_Space[i]:SetPushed(0)
		end
	end
	--nªu ðan thuµc tính bäo thÕch, bi¬u hi®n nhu c¥u nguyên bäo lßþng
	GemcomupDate_UpdateYBRequire()
	
end
function GemcomupDate_Selected(gem_Index)
	if gem_Index < 1 or gem_Index > 4 then return end

	if g_GemcomupDate_Item==-1 then
		return
	end
	if g_GemcomupDate_Space[gem_Index]:GetActionItem() == -1 then
		PushDebugMessage("#{BSSJ_140816_18}")
		return
	end
	--trang phøc m¯t bäo thÕch
	local nGemType, nGemSubIndex = PlayerPackage : GetEquip_GemTypeSubindex(g_GemcomupDate_Item,gem_Index-1)
	if nGemType==31 or nGemType==32 or nGemType==33 then
		PushDebugMessage("#{BSSJ_140816_19}")
		return
	end
	local nGemID = PlayerPackage : GetEquip_GemID(g_GemcomupDate_Item,gem_Index-1)
	--minh tinh thÕch
	if PlayerPackage:IsDoubleGembyID(nGemID) == 1 then
		--b·i vì ti«n lãi minh tinh thÕch GemIndexvi cùng, không th¬ theo GemIndext¾i ra theo bäo thÕch c¤p b§c, cho nên, chï có th¬ cån cÑ bäo thÕch hay không · GemLevelup. Txttrung có nµi dung, ðªn phán ðoán hay không có th¬ thång c¤p
		local nextGemID,nextGemYB,nextGemID2,nextGemYB2=PlayerPackage:GetGemLevelupTBInfo(nGemID)
		if nextGemID>0 and nextGemID2>0 then
			GemcomupDate_Mjingshi_Button:Show()
			GemcomupDate_Mjingshi_TXT:Show()
			GemcomupDate_Mjingshi_Button:SetCheck(1)
			GemcomupDate_Jingshi_TXT:Show()
			GemcomupDate_Jingshi_Button:Show()
			GemcomupDate_Jingshi_Button:SetCheck(0)
			g_GemcomupDate_SubSel=1
		elseif nextGemID>0 then
			GemcomupDate_Mjingshi_Button:Show()
			GemcomupDate_Mjingshi_TXT:Show()
			GemcomupDate_Mjingshi_Button:SetCheck(1)
			GemcomupDate_Jingshi_TXT:Show()
			GemcomupDate_Jingshi_Button:Show()
			GemcomupDate_Jingshi_Button:SetCheck(0)
			g_GemcomupDate_SubSel=1
		elseif nextGemID2>0 then
			GemcomupDate_Mjingshi_Button:Show()
			GemcomupDate_Mjingshi_TXT:Show()
			GemcomupDate_Mjingshi_Button:SetCheck(0)
			GemcomupDate_Jingshi_TXT:Show()
			GemcomupDate_Jingshi_Button:Show()
			GemcomupDate_Jingshi_Button:SetCheck(1)
			g_GemcomupDate_SubSel=2
		else
			GemcomupDate_Mjingshi_Button:Hide()
			GemcomupDate_Mjingshi_TXT:Hide()
			GemcomupDate_Jingshi_TXT:Hide()
			GemcomupDate_Jingshi_Button:Hide()
			PushDebugMessage("#{BSSJ_140816_22}")
			g_GemcomupDate_SubSel=0
			return
		end
	else
		GemcomupDate_Mjingshi_Button:Hide()
		GemcomupDate_Mjingshi_TXT:Hide()
		GemcomupDate_Jingshi_TXT:Hide()
		GemcomupDate_Jingshi_Button:Hide()
		--cûng không c¤p b§c phán ðoán, trong ngoài tìm ðßþc cho dù có th¬ thång c¤p
		local nextGemID,nextGemYB,nextGemID2,nextGemYB2=PlayerPackage:GetGemLevelupTBInfo(nGemID)
		if nextGemID<=0 then
			PushDebugMessage( "#{BSSJ_140816_23}" )
			return
		end
	end
	g_GemcomupDate_Selected = gem_Index
	--selected Gem
	for i=1,4 do
		if i==g_GemcomupDate_Selected then
			g_GemcomupDate_Space[i]:SetPushed(1)
		else
			g_GemcomupDate_Space[i]:SetPushed(0)
		end
	end
	--nªu ðan thuµc tính bäo thÕch, bi¬u hi®n nhu c¥u nguyên bäo lßþng
	GemcomupDate_UpdateYBRequire()
end

function GemcomupDate_DoubleGem_Clicked(index)
	if index~=1 and index~=2 then return end
	--hay không là Song thuµc tính ThÕch Ð¥u
	if g_GemcomupDate_Item==-1 then
		return
	end

	if g_GemcomupDate_Selected < 1 or g_GemcomupDate_Selected > 4 then return end
	local nGemID = PlayerPackage : GetEquip_GemID(g_GemcomupDate_Item, g_GemcomupDate_Selected-1)
	if PlayerPackage:IsDoubleGembyID(nGemID)~=1 then
		return
	end
	local nextGemID,nextGemYB,nextGemID2,nextGemYB2=PlayerPackage:GetGemLevelupTBInfo(nGemID)
	if index==1 then
		if nextGemID>0 then
			g_GemcomupDate_SubSel=1
		else
			g_GemcomupDate_SubSel=2
			PushDebugMessage( "#{BSSJ_140816_56}" );
		end
	elseif index==2 then
		if nextGemID2>0 then
			g_GemcomupDate_SubSel=2
		else
			g_GemcomupDate_SubSel=1
			PushDebugMessage( "#{BSSJ_140816_55}" );
		end
	end
	GemcomupDate_Mjingshi_Button:SetCheck(0)
	GemcomupDate_Jingshi_Button:SetCheck(0)
	PushEvent( "GEM_LEVELUP_UPDATE_UI" );
	--ð±i m¾i nguyên bäo nhu c¥u lßþng
	GemcomupDate_UpdateYBRequire()
end

function GemcomupDate_UpdateYBRequire()
	GemcomupDate_OK:Disable()
	if g_GemcomupDate_Item==-1 then
		return
	end
	if g_GemcomupDate_Selected==-1 then
		return
	end
	if g_GemcomupDate_Space[g_GemcomupDate_Selected]:GetActionItem() == -1 then
		return
	end
	--
	local nGemID = PlayerPackage : GetEquip_GemID(g_GemcomupDate_Item,g_GemcomupDate_Selected-1)
	if nGemID<=0 then
		return
	end
	if PlayerPackage:IsDoubleGembyID(nGemID)==1 and g_GemcomupDate_SubSel==0 then
		return
	end
	local nextGemID,nextGemYB,nextGemID2,nextGemYB2=PlayerPackage:GetGemLevelupTBInfo(nGemID)
	if PlayerPackage:IsDoubleGembyID(nGemID)==1 and g_GemcomupDate_SubSel==2 then
		nextGemID=nextGemID2
		nextGemYB=nextGemYB2
	end
	GemcomupDate_NeedYuanbao:SetText(nextGemYB)
	GemcomupDate_OK:Enable()
end
--=========================================================
-- ð±i m¾i m£t biên
--=========================================================
function GemcomupDate_Update(itemIndex)
	local posBag = tonumber(itemIndex)--????
	local theAction = EnumAction(posBag, "packageitem")

	if theAction:GetID() ~= 0 then
		-- phán ðoán v§t ph¦m hay không Vi trang b¸
		--check equip point
		local equipPoint = LifeAbility:Get_Equip_Point(posBag)
		if equipPoint == -1 then--????
--			PushDebugMessage("#{BSSJ_140816_53}")--#HChï có th¬ ð¬ vào trang b¸.
			return
		elseif equipPoint == 8 then--??
			PushDebugMessage("#{BSSJ_140816_53}")--#H???????
			return
		elseif equipPoint == 16 then--??
			PushDebugMessage("#{BSSJ_140816_16}")--#H???????????
			return
		end

		--check have gem
		local holecount = LifeAbility:GetEquip_HoleCount(posBag)
		local gemcount = LifeAbility:GetEquip_GemCount(posBag)
		if gemcount == 0 then
			PushDebugMessage("#{BSSJ_140816_17}")
			return
		end
		--không làm thêm khóa phán ðoán

		-- nªu Không cách nµi ðã có trang b¸, thay chi
		if g_GemcomupDate_Item ~= -1 then
			LifeAbility:Lock_Packet_Item(g_GemcomupDate_Item, 0)
		end
		GemcomupDate_Special_Button:SetActionItem(theAction:GetID())
		LifeAbility:Lock_Packet_Item(posBag, 1)
		g_GemcomupDate_Item = posBag

		--b¯n bäo thÕch v¸ trí chiªu r÷i
		local _,_,_,holecount=LifeAbility:Stiletto_Preparation(g_GemcomupDate_Item, 1)
		LifeAbility:SplitGem_Update(g_GemcomupDate_Item)
		for i=1,4 do
			local nItemIndex = LifeAbility:LuaFnGetEquipGemId(g_GemcomupDate_Item, i-1)	
			if nItemIndex ~= -1 then
				local Action = DataPool:CreateActionItemForShow(nItemIndex, 1)
				if Action and Action:GetID() ~= 0 then
						g_GemcomupDate_Space[i]:SetActionItem(Action:GetID())
				else
						g_GemcomupDate_Space[i]:SetActionItem(-1)
						--g_GemcomupDate_Space[i]:SetToolTip("#{BSLCYH_130529_14}")
				end
			else
				g_GemcomupDate_Space[i]:SetActionItem(-1)
				--g_GemcomupDate_Space[i]:SetToolTip("#{BSLCYH_130529_14}")
			end

			if i > holecount then
--													--nªu không thiªt trí Vi kinh ði¬n hãy tài nguyên
				g_GemcomupDate_Space[i]:SetProperty( "BackImage", "set:Agname3 image:BaoShiCheckFeng" )

			end
		end
		
		--bøi hoá thång c¤p cái nút
	else
		GemcomupDate_Clear()
	end
	--ki¬m tra ðo lß¶ng bøi hoá cái nút
end

--=========================================================
-- l¤y ra cØa s± nµi ð¬ vào v§t ph¦m
--=========================================================
function GemcomupDate_Resume_GemInfo()
	if this:IsVisible() then
		GemcomupDate_Clear()
	end
end

--=========================================================
-- xác ð¸nh ch¤p hành công nång
--=========================================================
function GemcomupDate_Submit()
	-- an toàn th¶i gian
	if (tonumber(DataPool:GetLeftProtectTime()) > 0) then
		PushDebugMessage("#{OR_PILFER_LOCK_FLAG}")
		return
	end
	-- nh¸ c¤p m§t mã  ði®n thoÕi m§t bäo ki¬m tra
	if CheckPhoneMibaoAndMinorPassword() ~= 1 then
		return
	end
	if g_GemcomupDate_Item==-1 then
		return
	end
	--check equip point
	local equipPoint = LifeAbility:Get_Equip_Point(g_GemcomupDate_Item)
--	PushDebugMessage("equipPoint="..equipPoint)
	if equipPoint == -1 then--????
		return
	elseif equipPoint == 8 then--??????
		return
	elseif equipPoint == 16 then--??
		PushDebugMessage("#{BSSJ_140816_24}")
		return
	end

	--check have gem
	local holecount = LifeAbility:GetEquip_HoleCount(g_GemcomupDate_Item)
	local gemcount = LifeAbility:GetEquip_GemCount(g_GemcomupDate_Item)
	if gemcount == 0 then
		PushDebugMessage("#{BSSJ_140816_25}")
		return
	end
	
	if g_GemcomupDate_Selected==-1 then
		return
	end
	if g_GemcomupDate_Space[g_GemcomupDate_Selected]:GetActionItem() == -1 then
		PushDebugMessage("#{BSSJ_140816_26}")
		return
	end
	--trang phøc m¯t bäo thÕch
	local nGemType, nGemSubIndex = PlayerPackage : GetEquip_GemTypeSubindex(g_GemcomupDate_Item,g_GemcomupDate_Selected-1)
	if nGemType==31 or nGemType==32 or nGemType==33 then
		PushDebugMessage("#{BSSJ_140816_27}")
		return
	end
	local nGemID = PlayerPackage : GetEquip_GemID(g_GemcomupDate_Item,g_GemcomupDate_Selected-1)
	--minh tinh thÕch
	local bIsDoubleGem=PlayerPackage:IsDoubleGembyID(nGemID)
	local nextGemID,nextGemYB,nextGemID2,nextGemYB2=PlayerPackage:GetGemLevelupTBInfo(nGemID)

	if bIsDoubleGem==1 then
		if g_GemcomupDate_SubSel==0 then
			PushDebugMessage("#{BSSJ_140816_30}")
			return
		end
		if g_GemcomupDate_SubSel==2 then
			nextGemID=nextGemID2
			nextGemYB=nextGemYB2
		end
		if nextGemID<=0 then
			PushDebugMessage("#{BSSJ_140816_35}")
			return
		end
	else
		if nextGemID<=0 then
			PushDebugMessage("#{BSSJ_140816_23}")
			return
		end
	end

	local nCurYB=tonumber(Player:GetData("YUANBAO"))
	if nCurYB<nextGemYB then
		PushDebugMessage("#{BSSJ_140816_51}")
		return
	end

	--tiêu phí hÕn mÑc cao nh¤t phóng t¾i Serverðoan phán ðoán
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnAskGemLevelup")
		Set_XSCRIPT_ScriptID(290207)
		Set_XSCRIPT_Parameter(0, g_GemcomupDate_Item)
		Set_XSCRIPT_Parameter(1, g_GemcomupDate_Selected)
		Set_XSCRIPT_Parameter(2, g_GemcomupDate_SubSel)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	GemcomupDate_Clear()

end

--=========================================================
-- ðóng cØa m£t biên
--=========================================================
function GemcomupDate_Close()
	this:Hide()
	return
end

--=========================================================
-- m£t biên che d¤u
--=========================================================
function GemcomupDate_OnHiden()
	StopCareObject_GemcomupDate()
	GemcomupDate_Clear()
	return
end

--=========================================================
-- b¡t ð¥u quan tâm NPC,
-- · b¡t ð¥u quan tâm phía trß¾c c¥n trß¾c xác ð¸nh này m£t biên có phäi hay không ðã có'quan tâm'NPC,
-- nªu có trong l¶i nói, trß¾c hüy bö ðã có'quan tâm'
--=========================================================
function GemcomupDate_BeginCareObject()
	
end

--=========================================================
-- ðình chï v¾i m² NPCquan tâm
--=========================================================
function StopCareObject_GemcomupDate()

end


function GemcomupDate_Frame_On_ResetPos()
  GemcomupDate_Frame:SetProperty("UnifiedPosition", g_GemcomupDate_Frame_UnifiedPosition);
end


function GemcomupDate_SpecialBTN_RBClicked()
	GemcomupDate_Resume_GemInfo()
end

function GemcomupDate_querengoumai_Clicked()

--		GemcomupDate_YuanBaoPay_Button:SetCheck(1)
		NpcShop:SetGemLevelupDirectly(0)

end

function GemcomupDate_ChangeTabIndex(nIndex)

	
	
	local nUI = 0
	if 1 == nIndex then
		nUI = 23
	elseif 2 == nIndex then
		nUI = 112236
	elseif 3 == nIndex then
		nUI = 112237
	elseif 4 == nIndex then
		nUI = 201210120
	elseif 5 == nIndex then
		nUI = 201210121
	elseif 6 == nIndex then
		return
	end
	PushEvent("UI_COMMAND", nUI)
end
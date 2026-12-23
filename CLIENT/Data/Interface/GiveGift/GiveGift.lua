--GiveGift.lua
--tinh tr§n -l­ v§t m£t biên
local g_Frame_UnifiedPosition
local g_NpcTarget_Id = 0
local g_YingXiong_Id = 0
local g_Interests_Id = 0

local g_YingXiongLevel_Flag = {
	"set:Rune_Star01 image:JiaoBiao1",
	"set:Rune_Star01 image:JiaoBiao4",
	"set:Rune_Star01 image:JiaoBiao5",
	"set:Rune_Star01 image:JiaoBiao3",
	"set:Rune_Star01 image:JiaoBiao2",
}
--dñ thêm täi hàm s¯, có th¬ h½n næa chï có th¬ · trong này ðång kí k¸ch bän g¯c quan tâm chuy®n ki®n
function GiveGift_PreLoad()
	this:RegisterEvent("SCENE_TRANSED",false)
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("YINGXIONG_CHANGE",false)
	this:RegisterEvent("PACKAGE_ITEM_CHANGED_EX",false)
	this:RegisterEvent("GIVEGIFT_OPEN_CLOSE",false)
end

--thêm täi cØa s± th¶i ði¬m thuyên chuy¬n hàm s¯, thêm täi cØa s± ði®u hát th¸nh hành dùng mµt l¥n
function GiveGift_OnLoad()
	g_Frame_UnifiedPosition = GiveGift_Frame:GetProperty("UnifiedPosition")
end

--hß·ng Ñng sñ ki®n hàm s¯, ðß½ng ðång kí chuy®n ki®n phát sinh tình hình ð£c bi®t lúc ¤y thuyên chuy¬n hàm s¯
function GiveGift_OnEvent(event)
	if (event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED") then
		GiveGift_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
	elseif ( event == "SCENE_TRANSED" ) then
		this:Hide()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 14260001 ) then
		g_YingXiong_Id = tonumber(arg1)
		g_Interests_Id = tonumber(arg2)

		GiveGift_FullUpInfo()
		GiveGift_FullUpAwardInfo()
		if this:IsVisible() then
			this:Hide();
		end
		this:Show()
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 14260002 ) then
		local gift_flag = Get_XParam_INT( 0 )
		local level_flag = Get_XParam_INT( 1 )
		local attr_flag = Get_XParam_INT( 2 ) 
		PushEvent("YINGXIONG_REDPOINT", gift_flag, level_flag, attr_flag) 
	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 14260003 ) then
		GiveGift_FullUpInfo()
		GiveGift_FullUpAwardInfo()
	elseif ( event == "YINGXIONG_CHANGE" ) then
		-- PushDebugMessage("GiveGift_OnEvent:==:YINGXIONG_CHANGE:"..(arg0 or "nil"))
		if tonumber(arg0) ~= g_YingXiong_Id then return end
		GiveGift_FullUpInfo()
	elseif ( event == "PACKAGE_ITEM_CHANGED_EX" ) then 
		GiveGift_FullUpInfo()
	elseif ( event == "GIVEGIFT_OPEN_CLOSE" ) then 
		this:Hide()
	end 
end

--dß¾i chï dùng ð¬ hµ tñ ð¸nh nghîa hàm s¯
function GiveGift_OnHidden()
	this:Hide()
end
function GiveGift_GetTijiaoAward()
	local nYingXiongId = g_YingXiong_Id
	local nInterestsId = g_Interests_Id
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "Gift_GetTJAward" ); 		-- ???
		Set_XSCRIPT_ScriptID( 888052 );						-- ????
		Set_XSCRIPT_Parameter( 0, nYingXiongId );
		Set_XSCRIPT_Parameter( 1, nInterestsId );
		Set_XSCRIPT_ParamCount( 2 );						-- ????
	Send_XSCRIPT()
end
function GiveGift_GiveOneTime()
	local nYingXiongId = g_YingXiong_Id
	local nInterestsId = g_Interests_Id
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenXZ3_GiveGift" ); 		-- ???
		Set_XSCRIPT_ScriptID( 888558 );						-- ????
		Set_XSCRIPT_Parameter( 0, 1 );
		Set_XSCRIPT_Parameter( 1, nYingXiongId );
		Set_XSCRIPT_Parameter( 2, nInterestsId );
		Set_XSCRIPT_ParamCount( 3 );						-- ????
	Send_XSCRIPT()
end
function GiveGift_GiveTenTime()
	local nYingXiongId = g_YingXiong_Id
	local nInterestsId = g_Interests_Id
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OpenXZ3_GiveGift" ); 		-- ???
		Set_XSCRIPT_ScriptID( 888558 );						-- ????
		Set_XSCRIPT_Parameter( 0, 10 );
		Set_XSCRIPT_Parameter( 1, nYingXiongId );
		Set_XSCRIPT_Parameter( 2, nInterestsId );
		Set_XSCRIPT_ParamCount( 3 );						-- ????
	Send_XSCRIPT()
end
function GiveGift_GetYingXiongLevel_Flag(nYingXiongLevel)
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
function GiveGift_FullUpInfo()
	local nYingXiongId = g_YingXiong_Id
	local nInterestsId = g_Interests_Id
	if nInterestsId == 0 then
		nInterestsId = 1
	end
	
	GiveGift_HeroInfo_HeroHead:SetProperty( "Image", DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "HeadImage") )
	GiveGift_HeroInfo_HeroName:SetText(DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Name") )
	local Item = {}
	local InterestsId,nInterests1,XinJueID = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId, "Interests")
	local nItemId1 = DataPool:LuaFnGetXingZhen_InterestsInfo(InterestsId, "Shouli_ItemId1")
	local nItemId2 = DataPool:LuaFnGetXingZhen_InterestsInfo(nInterests1, "Shouli_ItemId1")
	local nMaxLevel = DataPool:LuaFnGetXingZhen_InterestsInfo(InterestsId, "MaxLevel")
	Item[1] = nItemId1
	Item[2] = nItemId2
	local objAction = GemMelting:UpdateProductAction(tonumber(Item[nInterestsId]))
	GiveGift_HeroInfo_GiftIcon:SetActionItem(objAction:GetID());
	-- anh hùng häo cäm ðµ
	local nYingXiongLevel = DataPool:LuaFnGetXingZhen_YingXiongHaoganLevel(nYingXiongId)
	GiveGift_HeroInfo_HeroIntimacy:SetText(string.format("#c614e30kªt giao ðµ: %s#-70", nYingXiongLevel))
	GiveGift_LikeLevel:SetProperty( "Image", GiveGift_GetYingXiongLevel_Flag(nYingXiongLevel) );
	-- nh§n quà t£ng s¯ l¥n
	local nTotalGiveNum = {}
	nTotalGiveNum[1],nTotalGiveNum[2] = DataPool:LuaFnGetXingZhen_YingXiongInfo(nYingXiongId,"SongLi")
	GiveGift_GiftItem1_TotalGive:SetText(string.format("#c614e30cµng nh§n quà t£ng: #c009933%s#c614e30/%s#c614e30", nTotalGiveNum[nInterestsId], nMaxLevel*10))

	if nTotalGiveNum[nInterestsId] == nMaxLevel*10 then
		GiveGift_BonusIcon:Hide()
		GiveGift_GiftAccumulative:Hide()
	else
		GiveGift_BonusIcon:Hide()
		GiveGift_GiftAccumulative:Hide()
	end
end

function GiveGift_HelpInfo_Clicked()
	local nYingXiongId = g_YingXiong_Id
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

	PushEvent( "UI_COMMAND",2021122605, "GiveGift", szInfo, "#{XZYX_200309_383}")
end
function GiveGift_FullUpAwardInfo()
	local nYingXiongId = g_YingXiong_Id
	
	local nAward_MaxLevel = DataPool:LuaFnGetXingZhen_YingXiongHaoganLevel(nYingXiongId)
	local Level1 =  DataPool:LuaFnGetSkillCardInfo(nYingXiongId,"Level")
	local heroID, heroRelate = DataPool:LuaFnGetSkillCardLevelNeed(nYingXiongId, Level1)
	local szSkillName = DataPool:LuaFnGetSkillCardInfo(nYingXiongId, "Name")
	if nAward_MaxLevel == 10000 and Level1 == 5 then 
		GiveGift_HaoGanDu2:Hide()
		GiveGift_HeroInfo_QuestionMark:Hide()

		GiveGift_HaoGanDu:SetText(string.format("#c614e30cùng nên danh sî kªt giao ðµ ðã ð¥y.", szSkillName))
	else
		GiveGift_HaoGanDu2:Hide()
		GiveGift_HeroInfo_QuestionMark:Show()

		GiveGift_HaoGanDu:SetText(string.format("#c614e30kªt giao ðµ ðÕt t¾i #c009933%s#c614e30khi, bí kÛ: #c009933%s#c614e30có th¬ thång t¾i #c009933%s#c614e30c¤p.", heroRelate, szSkillName, tostring(Level1+1)))
	end
end
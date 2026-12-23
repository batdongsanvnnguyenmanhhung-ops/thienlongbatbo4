--ð¯i tßþng kinh mÕch bi¬u hi®n
--2019-10-18 18: 26: 57  Tiêu Dao TØ
local OTHER_XUEWEI_LIST = {}
local OTHER_XUEWEI_LIST_NAN = {}
local OTHER_XUEWEI_ANIMATE_NAN = {}
local OTHER_XUEWEI_ANIMATE_NAN_ENHANSE = {}

local OTHER_XUEWEI_SELECT = -1; --??????
local OTHER_XUEWEI_ANIMATE_ENHANSE = {}
local OTHER_XUEWEI_ANIMATE = {}

local iSexy = 0
local OTHER_XUEWEI_LIST_DATA = {}

--huy®t v¸ không có bí pháp khi ð° tiêu (nhßng kích hoÕt)
local g_XueWei_Image_NoMifa =  "set:WM_Jingmai1 image:JingMai_Anniu_Jihuo"
--huy®t v¸ không có bí pháp khi ð° tiêu (không kích hoÕt)
local g_XueWei_Image_NoActive = "set:WM_Jingmai1 image:JingMai_Anniu_Weijihuo"
--huy®t v¸ có bí pháp ð¯i Ñng ð° tiêu
local g_XueWei_Image_Set = {
  [0] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--??
  [1] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--??
  [2] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--??
  [3] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--??
  [4] = "set:WM_Jingmai1 image:JingMai_Anniu_Hong",--??
  [5] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--??
  [6] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--??
}

-- m£t biên cam ch¸u tß½ng ð¯i v¸ trí
local g_Ohter_XueWei_Frame_UnifiedXPosition;
local g_Other_XueWei_Frame_UnifiedYPosition;

function TargetJingMai_PreLoad()

	-- Tá Khai m£t biên
	this:RegisterEvent("OPEN_OTHERPLAYER_JINGMAI");
	this:RegisterEvent("UI_COMMAND");

	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

end

function TargetJingMai_OnLoad()

	OTHER_XUEWEI_LIST[0] = TargetJingMai_TianJing --??
	OTHER_XUEWEI_LIST[1] = TargetJingMai_YangChi --??
	OTHER_XUEWEI_LIST[2] = TargetJingMai_XueHai --??
	OTHER_XUEWEI_LIST[3] = TargetJingMai_QiMen --??
	OTHER_XUEWEI_LIST[4] = TargetJingMai_TanZhong --??
	OTHER_XUEWEI_LIST[5] = TargetJingMai_ShenTing --??
	OTHER_XUEWEI_LIST[6] = TargetJingMai_RenZhong --??

	-- bäo t°n m£t biên cam ch¸u tß½ng ð¯i v¸ trí
	g_Ohter_XueWei_Frame_UnifiedXPosition	= TargetJingMai_Frame : GetProperty("UnifiedXPosition");
	g_Other_XueWei_Frame_UnifiedYPosition	= TargetJingMai_Frame : GetProperty("UnifiedYPosition");

end

-- OnEvent
function TargetJingMai_OnEvent(event)

	if (event == "UI_COMMAND" and tonumber(arg0) == 2019012102) then

	    if(this:IsVisible()) then
			this:Hide();
			return;
		end
		iSexy = SystemSetup:GetPrivateInfo("other","sex");

		--Tá Khai cûng gia tång tips
		if OTHER_XUEWEI_LIST_NAN[0] == nil then
			OTHER_XUEWEI_LIST_NAN[0] = TargetJingMai_NAN_TianJing --??
			OTHER_XUEWEI_LIST_NAN[1] = TargetJingMai_NAN_YangChi --??
			OTHER_XUEWEI_LIST_NAN[2] = TargetJingMai_NAN_XueHai --??
			OTHER_XUEWEI_LIST_NAN[3] = TargetJingMai_NAN_QiMen --??
			OTHER_XUEWEI_LIST_NAN[4] = TargetJingMai_NAN_TanZhong --??(??????)
			OTHER_XUEWEI_LIST_NAN[5] = TargetJingMai_NAN_ShenTing --??
			OTHER_XUEWEI_LIST_NAN[6] = TargetJingMai_NAN_RenZhong --??(??????)
		end
		if OTHER_XUEWEI_LIST[0] == nil then
			OTHER_XUEWEI_LIST[0] = TargetJingMai_TianJing --??
			OTHER_XUEWEI_LIST[1] = TargetJingMai_YangChi --??
			OTHER_XUEWEI_LIST[2] = TargetJingMai_XueHai --??
			OTHER_XUEWEI_LIST[3] = TargetJingMai_QiMen --??
			OTHER_XUEWEI_LIST[4] = TargetJingMai_TanZhong --??(??????)
			OTHER_XUEWEI_LIST[5] = TargetJingMai_ShenTing --??
			OTHER_XUEWEI_LIST[6] = TargetJingMai_RenZhong --??(??????)
		end

		if iSexy == 1 then
			TargetJingMai_NAN_BEIJING1:Show();

			TargetJingMai_BEIJING1:Hide()

			TargetJingMai_NV_Head:Hide()
			TargetJingMai_Head:Show()

			for i=0,6 do
				OTHER_XUEWEI_LIST[i]:Hide()
				OTHER_XUEWEI_LIST_NAN[i]:Show()
			end
		else
			TargetJingMai_NAN_BEIJING1:Hide();

			TargetJingMai_BEIJING1:Show()
			TargetJingMai_NV_Head:Show()
			TargetJingMai_Head:Hide()

			for i=0,6 do
				OTHER_XUEWEI_LIST[i]:Show()
				OTHER_XUEWEI_LIST_NAN[i]:Hide()
			end
		end

	    local OtherUnionPos = Variable:GetVariable("OtherUnionPos");
	    if(OtherUnionPos ~= nil) then
		    TargetJingMai_Frame:SetProperty("UnifiedPosition", OtherUnionPos);
    	end

	    OTHER_XUEWEI_SELECT = -1;

		Other_XueWei_SetSelectState()
		Other_XueWei_SetTabState()
		Other_XueWei_Update()
		this:Show();
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide();
		return;
	end

	-- trò ch½i cØa s± nhö ðã xäy ra biªn hóa
	if (event == "ADJEST_UI_POS" ) then
		-- ð±i m¾i kinh mÕch m£t biên v¸ trí
		OtherJingMai_Frame_On_ResetPos()

	-- trò ch½i nh§n thÑc ðã xäy ra biªn hóa
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ð±i m¾i kinh mÕch m£t biên v¸ trí
		OtherJingMai_Frame_On_ResetPos()
	end

end

function OtherJingMai_SelfEquip_Page_Switch()

	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201810071)
	this:Hide();
end

function OtherJingMai_Pet_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	SystemSetup:OpenPetFrame("other");
	this:Hide();
end

--Th¥n Mµc Vß½ng Ðïnh
function OtherJingMai_TargetShenDing_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
end

function OtherJingMai_OtherArmor_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end

function TargetJingMai_SelfData_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	SystemSetup:OpenPrivatePage("other")
	this:Hide();
end


function OtherJingMai_TargetJingMai_Page_Switch()
	TargetJingMai_JingMaiInfo:SetCheck(1)
end


function OtherJingMai_Wuhun_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end

function TargetJingMai_ZhenYuan_Down()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end

function TargetJingMai_TargetMiji_Down()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end

function Other_XueWei_SetTabState()
	TargetJingMai_Equip:SetCheck(0)
	TargetJingMai_SelfData:SetCheck(0)
	TargetJingMai_Pet:SetCheck(0)
	TargetJingMai_Wuhun:SetCheck(0)
	TargetJingMai_Ride:SetCheck(0)
	TargetJingMai_JingMaiInfo:SetCheck(1)
end

function OtherJingMai_XueWei_Clicked(nIndex)
	if(nIndex < 7 and nIndex >= 0) then
		OTHER_XUEWEI_SELECT = nIndex
		OTHER_XUEWEI_SELECTed_Update()
		Other_XueWei_SetSelectState()
	end
end


function OtherJingMai_SetTabColor(idx)

end
--===============================================
-- ð±i m¾i
--===============================================
function Other_XueWei_Update()
	OtherJingMai_SetTabColor(5)
	for i = 0, 6 do
		local nSkillData = DataPool:GetTgrJingMaiMiFaInfo(i + 1)
		if SkillJinJie[nSkillData] ~= nil then
			local theAction = EnumAction(0, "xinfa")
			if(theAction:GetID() ~= 0) then
				if iSexy == 1 then
					OTHER_XUEWEI_LIST_NAN[i]:Enable()
				else
					OTHER_XUEWEI_LIST[i]:Enable()
				end
			end
		end

		local MifaName = GetOtherMifaInfo(i, "MifaName")
		if MifaName ~= nil then
			--thuyªt minh nên huy®t v¸ có bí pháp
			if iSexy == 1 then
				OTHER_XUEWEI_LIST_NAN[i]:SetProperty("NormalImage", g_XueWei_Image_Set[i])
				OTHER_XUEWEI_LIST_NAN[i]:SetProperty("HoverImage", g_XueWei_Image_Set[i])
				OTHER_XUEWEI_LIST_NAN[i]:SetProperty("PushedImage", g_XueWei_Image_Set[i])
			else
				OTHER_XUEWEI_LIST[i]:SetProperty("NormalImage", g_XueWei_Image_Set[i])
				OTHER_XUEWEI_LIST[i]:SetProperty("HoverImage", g_XueWei_Image_Set[i])
				OTHER_XUEWEI_LIST[i]:SetProperty("PushedImage", g_XueWei_Image_Set[i])
			end
		else
			if iSexy == 1 then
				OTHER_XUEWEI_LIST_NAN[i]:SetProperty("NormalImage", g_XueWei_Image_NoMifa)
				OTHER_XUEWEI_LIST_NAN[i]:SetProperty("HoverImage", g_XueWei_Image_NoMifa)
				OTHER_XUEWEI_LIST_NAN[i]:SetProperty("PushedImage", g_XueWei_Image_NoMifa)
			else
				OTHER_XUEWEI_LIST[i]:SetProperty("NormalImage", g_XueWei_Image_NoMifa)
				OTHER_XUEWEI_LIST[i]:SetProperty("HoverImage", g_XueWei_Image_NoMifa)
				OTHER_XUEWEI_LIST[i]:SetProperty("PushedImage", g_XueWei_Image_NoMifa)
			end
		end
	end
    OTHER_XUEWEI_SELECTed_Update()
end
--===============================================
-- kinh mÕch s¯ li®u thu hoÕch
--===============================================

function GetOtherMifaInfo(nIndex,DataType)
	if DataType == "MenpaiID" then
		--n½i này tÕm th¶i trß¾c không ð¬ dùng
		local nSkillData = DataPool:GetTgrJingMaiMiFaInfo(nIndex + 1)
		if nSkillData ~= 0 then
			return SkillJinJie[nSkillData][8] --ADD
		else
			return nil
		end
	end
	if DataType == "MifaName" then
		local nSkillData = DataPool:GetTgrJingMaiMiFaInfo(nIndex + 1)
		local nLevel = DataPool:GetTgrJingMaiMiFaInfoEx()
		if nLevel < 0 or nLevel > 4 then
		   return nil
		end 
		if nSkillData ~= 0 then
			return SkillJinJie[nSkillData][nLevel+1]
		else
			return nil
		end
	end
	if DataType == "bActived" then	
		nIndex = nIndex + 1
		local nSkillData = DataPool:GetTgrJingMaiMiFaInfo(nIndex)
		if nSkillData ~= 0 then
			return 1
		else
			if nIndex == 1 or nIndex == 2 or nIndex == 3 then
				local _,nXiuLianMiJiLevel,_,_,_ = DataPool:GetTgrXiuLianMiJiInfo(1,1)
				if nXiuLianMiJiLevel >= 10 then
					return 1
				else
					return 0
				end
			elseif nIndex == 4 or nIndex == 5 or nIndex == 6 then
				local _,nXiuLianMiJiLevel_11,_,_,_ = DataPool:GetTgrXiuLianMiJiInfo(1,1)
				local _,nXiuLianMiJiLevel_12,_,_,_ = DataPool:GetTgrXiuLianMiJiInfo(2,1)
				if nXiuLianMiJiLevel_11 >= 20 and nXiuLianMiJiLevel_12 >= 20 then
					return 1
				else
					return 0
				end
			end
		end
	end
	if DataType == "MifaXiaoGuo" then
		local nSkillData = DataPool:GetTgrJingMaiMiFaInfo(nIndex + 1)
		if nSkillData ~= 0 then
			return SkillJinJie[nSkillData][6]
		else
			return nil
		end
	end
	if DataType == "XueWeiShuoMing" then
		local nXueWeiShuoMing = {}
		nXueWeiShuoMing[0] = "#WSân nhà, thü thiªu dß½ng mÕch huy®t v¸. \nThü thiªu dß½ng mÕch, khä tu luy®n công kích loÕi bí pháp." 
		nXueWeiShuoMing[1] = "#WDß½ng trì, thü thiªu dß½ng mÕch huy®t v¸. \nThü thiªu dß½ng mÕch, khä tu luy®n công kích loÕi bí pháp." 
		nXueWeiShuoMing[2] = "#WBi¬n máu, ch×ng m£t trång mÕch huy®t v¸. \nCh×ng m£t trång mÕch, khä tu luy®n giäm mi­n thß½ng t±n loÕi phòng ngñ loÕi bí pháp." 
		nXueWeiShuoMing[3] = "#WKi môn, ch×ng m£t trång mÕch huy®t v¸. \nCh×ng m£t trång mÕch, khä tu luy®n giäm mi­n thß½ng t±n loÕi phòng ngñ loÕi bí pháp." 
		nXueWeiShuoMing[4] = "#WKhí häi, nhâm mÕch huy®t v¸. \nNhâm mÕch, khä tu luy®n kh¯ng chª loÕi bí pháp." 
		nXueWeiShuoMing[5] = "#WTh¥n ðình, ð¯c mÕch huy®t v¸. \nÐ¯c mÕch, khä tu luy®n giäm b¾t kh¯ng chª th¶i gian ho£c tÖ l® phòng ngñ loÕi bí pháp." 
		nXueWeiShuoMing[6] = "#WChí dß½ng, ð¯c mÕch huy®t v¸. \nÐ¯c mÕch, khä tu luy®n giäm b¾t kh¯ng chª th¶i gian ho£c tÖ l® phòng ngñ loÕi bí pháp." 
		return nXueWeiShuoMing[nIndex]
	end
	if DataType == "IconName" then
		local nSkillData = DataPool:GetTgrJingMaiMiFaInfo(nIndex + 1)
		if nSkillData ~= 0 then
			return SkillJinJie[nSkillData][7]
		else
			return nil
		end
	end
end
--===============================================
-- lña ch÷n huy®t v¸ sau näy sinh cái m¾i
--===============================================
function  OTHER_XUEWEI_SELECTed_Update()
	
	if OTHER_XUEWEI_SELECT < 0 or OTHER_XUEWEI_SELECT > 6 then
		TargetJingMai_MifaName:SetText("")
		TargetJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_05}")
		TargetJingMai_dis:SetText("#{MPJJ_XT_XML_02}")
		TargetJingMai_Item:SetProperty("Image", "")
		return
	end

	--cån cÑ lña ch÷n nh§n ðßþc bí pháp tin tÑc
	local MifaName = GetOtherMifaInfo(OTHER_XUEWEI_SELECT, "MifaName")
	if MifaName == nil then
		--thuyªt minh nên huy®t v¸ không có bí pháp
		TargetJingMai_MifaName:SetText("")
	else
		--thiªt trí bí pháp tên
		TargetJingMai_MifaName:SetText(MifaName)
	end

	--thiªt trí hi®u quä miêu tä
	local MifaXiaoGuo = GetOtherMifaInfo(OTHER_XUEWEI_SELECT, "MifaXiaoGuo")
	if MifaXiaoGuo ~= nil then
		TargetJingMai_Jinjiexiaoguo:SetText(MifaXiaoGuo)
	else
		TargetJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_05}")
	end

	local ZhengtiMiaosu = GetOtherMifaInfo(OTHER_XUEWEI_SELECT, "XueWeiShuoMing")
	if ZhengtiMiaosu ~= nil then
		TargetJingMai_dis:SetText(ZhengtiMiaosu)
	else
		TargetJingMai_dis:SetText("#{MPJJ_XT_XML_02}")
	end

	--thiªt trí ð° tiêu
	local IconName = GetOtherMifaInfo(OTHER_XUEWEI_SELECT, "IconName")
	if IconName == nil then
		--thuyªt minh nên huy®t v¸ không có bí pháp
		TargetJingMai_Item:SetProperty("Image", "")
	else
		--thiªt trí bí pháp kÛ nång ð° tiêu
		TargetJingMai_Item:SetProperty("Image", IconName)
	end

end
--===============================================
-- thiªt trí lña ch÷n trÕng thái
--===============================================
function Other_XueWei_SetSelectState()
  
end

--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function OtherJingMai_Frame_On_ResetPos()
	TargetJingMai_Frame : SetProperty("UnifiedXPosition", g_Ohter_XueWei_Frame_UnifiedXPosition);
	TargetJingMai_Frame : SetProperty("UnifiedYPosition", g_Other_XueWei_Frame_UnifiedYPosition);
end

--===============================================
-- ðóng cØa
--===============================================
function TargetJingMai_CloseUI()
	this:Hide()
end

function OtherJingMai_Infant_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end

function OtherJingMai_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end

function TargetJingMai_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end

function TargetJingMai_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

function TargetJingMai_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end
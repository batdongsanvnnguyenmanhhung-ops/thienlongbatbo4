--TargetJingMai.lua
local OTHER_XUEWEI_LIST = {}
local OTHER_XUEWEI_LIST_NAN = {}

local OTHER_XUEWEI_SELECT = -1; --Ä¬ÈÏÃ»ÓÐÑ¡ÖÐ

local OTHER_XUEWEI_TAB_TEXT = {};

--ÉèÖÃ¾­µä°æÊ¹ÓÃµÄÍ¼Æ¬×ÊÔ´

--Ñ¨Î»Ã»ÓÐÃØ·¨Ê±µÄÍ¼±ê(µ«¼¤»î)
local g_XueWei_Image_NoMifa =  "set:JingMaiUI image:JingMai_Anniu_Jihuo"
--Ñ¨Î»Ã»ÓÐÃØ·¨Ê±µÄÍ¼±ê(Ã»¼¤»î)
local g_XueWei_Image_NoActive = "set:Button image:JingMai_Anniu_Weijihuo"
--Ñ¨Î»ÓÐÃØ·¨¶ÔÓ¦µÄÍ¼±ê
local g_XueWei_Image_Set = {
                              [0] = "set:JingMaiUI image:JingMai_Anniu_Huang",--Ìì¾®
							  [1] = "set:JingMaiUI image:JingMai_Anniu_Huang",--Ñô³Ø
							  [2] = "set:JingMaiUI image:JingMai_Anniu_Lan",--Ñªº£
							  [3] = "set:JingMaiUI image:JingMai_Anniu_Lan",--»þÃÅ
							  [4] = "set:JingMaiUI image:JingMai_Anniu_Hong",--Æøº£
							  [5] = "set:JingMaiUI image:JingMai_Anniu_Lv",--ÉñÍ¥
							  [6] = "set:JingMaiUI image:JingMai_Anniu_Lv",--ÖÁÑô
}

-- ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
local g_Ohter_XueWei_Frame_UnifiedXPosition;
local g_Other_XueWei_Frame_UnifiedYPosition;

local g_TargetJingMai_selectFY = 0--µ±Ç°µÚ¼¸Ò³¾­Âö·ÖÒ³ 0 1 2
local g_TargetJingMai_activeFY = 0--µ±Ç°Ê¹ÓÃµÚ¼¸Ò³·ÖÒ³ 0 1 2
local g_TargetJingMai_FenyeBtn ={}

function TargetJingMai_PreLoad()

	-- ´ò¿ª½çÃæ
	this:RegisterEvent("OPEN_OTHERPLAYER_JINGMAI");

	--Àë¿ª³¡¾°£¬×Ô¶¯¹Ø±Õ
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);

	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

end

function TargetJingMai_OnLoad()
	if SystemSetup:IsClassic() == 0 then	--Èô¿Í»§¶ËÊÇÎ¨ÃÀ°æ£¬ÔòÖØÐÂÉèÖÃÍ¼Æ¬×ÊÔ´ÎªÎ¨ÃÀ°æ×ÊÔ´
		--Ñ¨Î»ÓÐÃØ·¨¶ÔÓ¦µÄÍ¼±ê
		g_XueWei_Image_Set = {
                              [0] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--Ìì¾®
							  [1] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--Ñô³Ø
							  [2] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--Ñªº£
							  [3] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--»þÃÅ
							  [4] = "set:WM_Jingmai1 image:JingMai_Anniu_Hong",--Æøº£
							  [5] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--ÉñÍ¥
							  [6] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--ÖÁÑô
							}
		--Ñ¨Î»Ã»ÓÐÃØ·¨Ê±µÄÍ¼±ê(µ«¼¤»î)
		g_XueWei_Image_NoMifa =  "set:WM_Jingmai1 image:JingMai_Anniu_Jihuo"
		--Ñ¨Î»Ã»ÓÐÃØ·¨Ê±µÄÍ¼±ê(Ã»¼¤»î)
		g_XueWei_Image_NoActive = "set:WM_Jingmai1 image:JingMai_Anniu_Weijihuo"
	end

	OTHER_XUEWEI_TAB_TEXT = {
		[0] = "Tr.b¸",
		"T.Tin",
		"Bí t¸ch",
		"Thú",
		"CßÞi",
		"MÕch",
	};

	OTHER_XUEWEI_LIST[0] = TargetJingMai_TianJing --Ìì¾®
	OTHER_XUEWEI_LIST[1] = TargetJingMai_YangChi --Ñô³Ø
	OTHER_XUEWEI_LIST[2] = TargetJingMai_XueHai --Ñªº£
	OTHER_XUEWEI_LIST[3] = TargetJingMai_QiMen --»þÃÅ
	OTHER_XUEWEI_LIST[4] = TargetJingMai_TanZhong --Ì´ÖÐ
	OTHER_XUEWEI_LIST[5] = TargetJingMai_ShenTing --ÉñÍ¥
	OTHER_XUEWEI_LIST[6] = TargetJingMai_RenZhong --ÈËÖÐ

	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_Ohter_XueWei_Frame_UnifiedXPosition	= TargetJingMai_Frame : GetProperty("UnifiedXPosition");
	g_Other_XueWei_Frame_UnifiedYPosition	= TargetJingMai_Frame : GetProperty("UnifiedYPosition");

	--g_TargetJingMai_FenyeBtn = 
	--{
	--	[0] = TargetJingMai_FenYe1,
	--	[1] = TargetJingMai_FenYe2,
	--	[2] = TargetJingMai_FenYe3,
	--}
	--ÆÁ±Î
	TargetJingMai_Btn:Hide()
end

-- OnEvent
function TargetJingMai_OnEvent(event)

	if ( event == "OPEN_OTHERPLAYER_JINGMAI" ) then

	    if(this:IsVisible()) then
			this:Hide();
			return;
		end

		if OTHER_XUEWEI_LIST_NAN[0] == nil then
			OTHER_XUEWEI_LIST_NAN[0] = TargetJingMai_NAN_TianJing --Ìì¾®
			OTHER_XUEWEI_LIST_NAN[1] = TargetJingMai_NAN_YangChi --Ñô³Ø
			OTHER_XUEWEI_LIST_NAN[2] = TargetJingMai_NAN_XueHai --Ñªº£
			OTHER_XUEWEI_LIST_NAN[3] = TargetJingMai_NAN_QiMen --»þÃÅ
			OTHER_XUEWEI_LIST_NAN[4] = TargetJingMai_NAN_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
			OTHER_XUEWEI_LIST_NAN[5] = TargetJingMai_NAN_ShenTing --ÉñÍ¥
			OTHER_XUEWEI_LIST_NAN[6] = TargetJingMai_NAN_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)
		end
		if OTHER_XUEWEI_LIST[0] == nil then
			OTHER_XUEWEI_LIST[0] = TargetJingMai_TianJing --Ìì¾®
			OTHER_XUEWEI_LIST[1] = TargetJingMai_YangChi --Ñô³Ø
			OTHER_XUEWEI_LIST[2] = TargetJingMai_XueHai --Ñªº£
			OTHER_XUEWEI_LIST[3] = TargetJingMai_QiMen --»þÃÅ
			OTHER_XUEWEI_LIST[4] = TargetJingMai_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
			OTHER_XUEWEI_LIST[5] = TargetJingMai_ShenTing --ÉñÍ¥
			OTHER_XUEWEI_LIST[6] = TargetJingMai_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)
		end

		local iSexy = Player:GeTargetSex()
		if iSexy == 1 then
			TargetJingMai_NAN_BEIJING1:Show();
			--TargetJingMai_NAN_BEIJING2:Show();

			TargetJingMai_BEIJING1:Hide()
			-- TargetJingMai_BEIJING2:Hide()

			TargetJingMai_NV_Head:Hide()
			TargetJingMai_Head:Show()

			for i=0,6 do
				OTHER_XUEWEI_LIST[i]:Hide()
				OTHER_XUEWEI_LIST_NAN[i]:Show()
			end
		else
			TargetJingMai_NAN_BEIJING1:Hide();
			--TargetJingMai_NAN_BEIJING2:Hide();

			TargetJingMai_BEIJING1:Show()
			-- TargetJingMai_BEIJING2:Show()

			TargetJingMai_NV_Head:Show()
			TargetJingMai_Head:Hide()

			for i=0,6 do
				OTHER_XUEWEI_LIST[i]:Show()
				OTHER_XUEWEI_LIST_NAN[i]:Hide()
			end
		end

		local obj_id = CachedTarget:GetData("NPCID", 1)
		if (type(obj_id) ~="number") then
			PushDebugMessage ("#{JSCK_90507_1}")				-- ¾àÀë¸ÃÍæ¼ÒÌ«Ô¶£¬ÎÞ·¨²é¿´×ÊÁÏ¡£
			return
		end
		this:CareObject(obj_id , 1, "TargetJingMai")

	    local OtherUnionPos = Variable:GetVariable("OtherUnionPos");
	    if(OtherUnionPos ~= nil) then
		    TargetJingMai_Frame:SetProperty("UnifiedPosition", OtherUnionPos);
    	end

	    OTHER_XUEWEI_SELECT = -1;
		_,_,g_TargetJingMai_activeFY =Player:LuaFnGetOtherJMFYinfo()
		g_TargetJingMai_selectFY =g_TargetJingMai_activeFY

		TargetJingMai_UpdateJMFYBtnStat()
		Other_XueWei_SetSelectState()
		Other_XueWei_SetTabState()
		Other_XueWei_Update()
		this:Show();
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide();
		return;
	end

	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	if (event == "ADJEST_UI_POS" ) then
		-- ¸üÐÂ¾­Âö½çÃæÎ»ÖÃ
		OtherJingMai_Frame_On_ResetPos()

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ¸üÐÂ¾­Âö½çÃæÎ»ÖÃ
		OtherJingMai_Frame_On_ResetPos()
	end

end

function OtherJingMai_SelfEquip_Page_Switch()

	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenEquipFrame("other");
	this:Hide();
end

function OtherJingMai_Pet_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	SystemSetup:OpenPetFrame("other");
	this:Hide();
end

--ÉñÄ¾Íõ¶¦
function OtherJingMai_TargetShenDing_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		local bRet = SystemSetup:OpenOtherShenDing();
		if bRet == 1 then
			this:Hide()
		end
	end	
end

function OtherJingMai_Ride_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	SystemSetup:OpenRidePage("other");
	this:Hide();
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
	this:Hide();
end

function TargetJingMai_ZhenYuan_Down()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Pneuma:ToggleTargetZhenYuanPage();
	if bRet == 1 then
		this:Hide()
	end
end

function TargetJingMai_TargetMiji_Down()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherMiji();
	this:Hide()
end

function Other_XueWei_SetTabState()
	TargetJingMai_Equip:SetCheck(0)
	TargetJingMai_SelfData:SetCheck(0)
	TargetJingMai_Miji:SetCheck(0)
	TargetJingMai_Pet:SetCheck(0)
	TargetJingMai_Wuhun:SetCheck(0)
	TargetJingMai_Ride:SetCheck(0)
	TargetJingMai_JingMaiInfo:SetCheck(1)
end


function OtherJingMai_XueWei_Clicked(nIndex)
	if(nIndex < 7 and nIndex >= 0) then
		local theAction = EnumAction(nIndex, "otherxueweiinfo")
		if(theAction:GetID() ~= 0) then
			OTHER_XUEWEI_SELECT = nIndex
			OTHER_XUEWEI_SELECTed_Update()
			Other_XueWei_SetSelectState()
		end
	end
end


function OtherJingMai_SetTabColor(idx)
	-- if(idx == nil or idx < 0 or idx > 5) then
		-- return;
	-- end

	-- --AxTrace(0,0,tostring(idx));
	-- local i = 0;
	-- local selColor = "#e010101#Y";
	-- local noselColor = "#e010101";
	-- local tab = {
								-- [0] = TargetJingMai_Equip,
								-- TargetJingMai_SelfData,
								-- TargetJingMai_Miji,
								-- TargetJingMai_Pet,
								-- TargetJingMai_Ride,
								-- TargetJingMai_JingMaiInfo,
							-- };

	-- while i < 6 do
		-- if(i == idx) then
			-- tab[i]:SetText(selColor..OTHER_XUEWEI_TAB_TEXT[i]);
		-- else
			-- tab[i]:SetText(noselColor..OTHER_XUEWEI_TAB_TEXT[i]);
		-- end
		-- i = i + 1;
	-- end
end
--===============================================
-- ¸üÐÂ
--===============================================
function Other_XueWei_Update()
	OtherJingMai_SetTabColor(5)
	local iSexy = Player:GeTargetSex()

	for i = 0, 6 do
		local theAction = EnumAction((g_TargetJingMai_selectFY*7)+i, "otherxueweiinfo")
		if(theAction:GetID() ~= 0) then
			if iSexy == 1 then
				OTHER_XUEWEI_LIST_NAN[i] : SetActionItem(theAction:GetID())
			else
				OTHER_XUEWEI_LIST[i] : SetActionItem(theAction:GetID())
			end
		end

		local MifaName = Player:GetOtherMifaInfo((g_TargetJingMai_selectFY*7)+i, "MifaName")
		if MifaName ~= nil then
			--ËµÃ÷¸ÃÑ¨Î»ÓÐÃØ·¨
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
-- Ñ¡ÔñÑ¨Î»ºóË¢ÐÂ
--===============================================
function  OTHER_XUEWEI_SELECTed_Update()

	if OTHER_XUEWEI_SELECT < 0 or OTHER_XUEWEI_SELECT > 6 then
		TargetJingMai_MifaName:SetText("")
		TargetJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_05}")
		TargetJingMai_dis:SetText("#{MPJJ_XT_XML_02}")
		TargetJingMai_Item:SetProperty("Image", "")
		return
	end

	--¸ù¾ÝÑ¡Ôñ»ñµÃÃØ·¨ÐÅÏ¢
	local MifaName = Player:GetOtherMifaInfo((g_TargetJingMai_selectFY*7)+OTHER_XUEWEI_SELECT, "MifaName")
	if MifaName == nil then
		--ËµÃ÷¸ÃÑ¨Î»Ã»ÓÐÃØ·¨
		TargetJingMai_MifaName:SetText("")
	else
		--ÉèÖÃÃØ·¨Ãû×Ö
		TargetJingMai_MifaName:SetText(MifaName)
	end

	--ÉèÖÃÐ§¹ûÃèÊö
	local MifaXiaoGuo = Player:GetOtherMifaInfo((g_TargetJingMai_selectFY*7)+OTHER_XUEWEI_SELECT, "MifaXiaoGuo")
	if MifaXiaoGuo ~= nil then
		TargetJingMai_Jinjiexiaoguo:SetText(MifaXiaoGuo)
	else
		TargetJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_05}")
	end

	local ZhengtiMiaosu = Player:GetOtherMifaInfo((g_TargetJingMai_selectFY*7)+OTHER_XUEWEI_SELECT, "XueWeiShuoMing")
	if ZhengtiMiaosu ~= nil then
		TargetJingMai_dis:SetText(ZhengtiMiaosu)
	else
		TargetJingMai_dis:SetText("#{MPJJ_XT_XML_02}")
	end

	--ÉèÖÃÍ¼±ê
	local IconName = Player:GetOtherMifaInfo((g_TargetJingMai_selectFY*7)+OTHER_XUEWEI_SELECT, "IconName")
	if IconName == nil then
		--ËµÃ÷¸ÃÑ¨Î»Ã»ÓÐÃØ·¨
		TargetJingMai_Item:SetProperty("Image", "")
	else
		--ÉèÖÃÃØ·¨¼¼ÄÜÍ¼±ê
		local sPos, ePos = string.find(IconName, "_")
		if sPos ~= nil then
			local filename = string.sub(IconName, 0, sPos-1)
			local value = string.format("set:%s image:%s", filename, IconName)
			TargetJingMai_Item:SetProperty("Image", value)
		else
			TargetJingMai_Item:SetProperty("Image", "")
		end
	end

end
--===============================================
-- ÉèÖÃÑ¨Î»Ñ¡ÖÐ×´Ì¬
--===============================================
function Other_XueWei_SetSelectState()
	local iSexy = Player:GeTargetSex()
  	for i=0, 6 do
  	  if(i == OTHER_XUEWEI_SELECT) then
		  if iSexy == 1 then
			OTHER_XUEWEI_LIST_NAN[i]:SetPushed(1)
		  else
			OTHER_XUEWEI_LIST[i]:SetPushed(1)
		  end
  	  else
		  if iSexy == 1 then
			OTHER_XUEWEI_LIST_NAN[i]:SetPushed(0)
		  else
			OTHER_XUEWEI_LIST[i]:SetPushed(0)
		  end
  	  end
	end
end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function OtherJingMai_Frame_On_ResetPos()


	TargetJingMai_Frame : SetProperty("UnifiedXPosition", g_Ohter_XueWei_Frame_UnifiedXPosition);
	TargetJingMai_Frame : SetProperty("UnifiedYPosition", g_Other_XueWei_Frame_UnifiedYPosition);

end

--===============================================
-- ¹Ø±Õ
--===============================================
function TargetJingMai_CloseUI()
		this:Hide()
end

function OtherJingMai_Infant_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Infant:Other_ToggleInfantPage();
	if bRet == 1 then
		this:Hide()
	end
end

function OtherJingMai_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenOtherJunXianPage();
	if bRet == 1 then
		this:Hide()
	end
end

function TargetJingMai_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenOtherFiveElementsPage()
end

function TargetJingMai_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("TOGLE_OTHERMARTIAL_PAGE")
	this:Hide()
end

function TargetJingMai_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("OTHERSUPERWEAPONDIYSKILL_OPENUI")
	this:Hide()
end

function TargetJingMai_Armor_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenUnderArmour("other")
end

function TargetJingMai_FenYe1_function()
	--g_TargetJingMai_selectFY = 0;
	--OTHER_XUEWEI_SELECT = -1;
	--TargetJingMai_UpdateJMFYBtnStat()
	--Other_XueWei_SetSelectState()
	--Other_XueWei_Update()
end

function TargetJingMai_FenYe2_function()
	--g_TargetJingMai_selectFY = 1;
	--OTHER_XUEWEI_SELECT = -1;
	--TargetJingMai_UpdateJMFYBtnStat()
	--Other_XueWei_SetSelectState()
	--Other_XueWei_Update()
end

function TargetJingMai_FenYe3_function()
	--g_TargetJingMai_selectFY = 2;
	--OTHER_XUEWEI_SELECT = -1;
	--TargetJingMai_UpdateJMFYBtnStat()
	--Other_XueWei_SetSelectState()
	--Other_XueWei_Update()
end

function TargetJingMai_UpdateJMFYBtnStat()--Ë¢ÐÂÒ»ÏÂÈý¸ö¾­Âö·ÖÒ³°´Å¥ ºÍ ÒÑÊ¹ÓÃ°´Å¥µÄ×´Ì¬
	--ÅÐ¶ÏÊÇ·ñ½âËø
	local tJMFY2,tJMFY3,_ = Player:LuaFnGetOtherJMFYinfo()
	if tJMFY2 == 0 then--µÚ¶þÒ³Ã»½âËø
		--g_TargetJingMai_FenyeBtn[1]:Disable()
		if g_TargetJingMai_selectFY == 1 then--Èç¹ûÑ¡ÖÐµÚ¶þÒ³£¬ÖØÐÂÑ¡ÖÐµÚÒ»Ò³
			g_TargetJingMai_selectFY = 0
		end
	else
		--g_TargetJingMai_FenyeBtn[1]:Enable()
	end
	if tJMFY3 == 0 then--µÚÈýÒ³Ã»½âËø
		--g_TargetJingMai_FenyeBtn[2]:Disable()--Èç¹ûÑ¡ÖÐµÚÈýÒ³£¬ÖØÐÂÑ¡ÖÐµÚÒ»Ò³
		if g_TargetJingMai_selectFY == 2 then
			g_TargetJingMai_selectFY = 0
		end
	else
		--g_TargetJingMai_FenyeBtn[2]:Enable()
	end
	--g_TargetJingMai_FenyeBtn[0]:SetProperty("Selected", "False")
	--g_TargetJingMai_FenyeBtn[1]:SetProperty("Selected", "False")
	--g_TargetJingMai_FenyeBtn[2]:SetProperty("Selected", "False")
	--g_TargetJingMai_FenyeBtn[g_TargetJingMai_selectFY]:SetProperty("Selected", "True")
	if g_TargetJingMai_selectFY == g_TargetJingMai_activeFY then
		--TargetJingMai_Btn:Show()
		--TargetJingMai_Btn:SetText("#{JMQH_230829_36}")
		--TargetJingMai_Btn:Disable()
	else
		--TargetJingMai_Btn:Hide()
	end
	--ÒªÊÇµÚ¶þÒ³µÚÈýÒ³¶¼Ã»½âËø£¬Ä¬ÈÏÊ¹ÓÃµÚÒ»Ò³£¬ÄÇÒÑÊ¹ÓÃµÄ°´Å¥¾Í²»ÏÔÊ¾ÁË£¬¸úÔ­±¾¹¦ÄÜ±£³ÖÒ»ÖÂ
	if tJMFY2 == 0 and tJMFY3 == 0 then
		--TargetJingMai_Btn:Hide()
	end
end
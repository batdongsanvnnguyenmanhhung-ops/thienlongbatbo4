
local XUEWEI_LIST = {}
local XUEWEI_LIST_NAN = {}

local XUEWEI_ANIMATE = {}
local XUEWEI_ANIMATE_NAN = {}
local XUEWEI_MASK = {}

--´òÉÏÃØ·¨µÄ¶¯»­
local XUEWEI_ANIMATE_ENHANSE = {}
local XUEWEI_ANIMATE_NAN_ENHANSE = {}
local XUEWEI_MASK_MAN = {}
local XUEWEI_SELECT = -1; --Ä¬ÈÏÃ»ÓÐÑ¡ÖÐl

local g_JingMai_FenYe = 0


-- ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
local g_XueWei_Frame_UnifiedXPosition;
local g_XueWei_Frame_UnifiedYPosition;

--Ñ¨Î»Ã»ÓÐÃØ·¨Ê±µÄÍ¼±ê(µ«¼¤»î)
local g_XueWei_Image_NoMifa =  "set:JingMaiUI image:JingMai_Anniu_Jihuo"
local g_XueWei_Image_NoMifa_Select =  "set:JingMaiUI image:JingMai_Anniu_Jihuo1" --Ñ¡ÖÐ
--Ñ¨Î»Ã»ÓÐÃØ·¨Ê±µÄÍ¼±ê(Ã»¼¤»î)
local g_XueWei_Image_NoActive = "set:JingMaiUI image:JingMai_Anniu_Weijihuo"
local g_XueWei_Image_NoActive_Select = "set:JingMaiUI image:JingMai_Anniu_Weijihuo1"--Ñ¡ÖÐ
--Ñ¨Î»ÓÐÃØ·¨¶ÔÓ¦µÄÍ¼±ê
local g_XueWei_Image_Set = {
                              [0] = "set:JingMaiUI image:JingMai_Anniu_Huang",--Ìì¾®
							  [1] = "set:JingMaiUI image:JingMai_Anniu_Huang",--Ñô³Ø
							  [2] = "set:JingMaiUI image:JingMai_Anniu_Lan",--Ñªº£
							  [3] = "set:JingMaiUI image:JingMai_Anniu_Lan",--»þÃÅ
							  [4] = "set:JingMaiUI image:JingMai_Anniu_Hong",--Æøº£
							  [5] = "set:JingMaiUI image:JingMai_Anniu_Lv",--ÉñÍ¥
							  [6] = "set:JingMaiUI image:JingMai_Anniu_Lv",--ÖÁÑô
							  [0+7] = "set:JingMaiUI image:JingMai_Anniu_Huang",--Ìì¾®
							  [1+7] = "set:JingMaiUI image:JingMai_Anniu_Huang",--Ñô³Ø
							  [2+7] = "set:JingMaiUI image:JingMai_Anniu_Lan",--Ñªº£
							  [3+7] = "set:JingMaiUI image:JingMai_Anniu_Lan",--»þÃÅ
							  [4+7] = "set:JingMaiUI image:JingMai_Anniu_Hong",--Æøº£
							  [5+7] = "set:JingMaiUI image:JingMai_Anniu_Lv",--ÉñÍ¥
							  [6+7] = "set:JingMaiUI image:JingMai_Anniu_Lv",--ÖÁÑô
							  [0+14] = "set:JingMaiUI image:JingMai_Anniu_Huang",--Ìì¾®
							  [1+14] = "set:JingMaiUI image:JingMai_Anniu_Huang",--Ñô³Ø
							  [2+14] = "set:JingMaiUI image:JingMai_Anniu_Lan",--Ñªº£
							  [3+14] = "set:JingMaiUI image:JingMai_Anniu_Lan",--»þÃÅ
							  [4+14] = "set:JingMaiUI image:JingMai_Anniu_Hong",--Æøº£
							  [5+14] = "set:JingMaiUI image:JingMai_Anniu_Lv",--ÉñÍ¥
							  [6+14] = "set:JingMaiUI image:JingMai_Anniu_Lv",--ÖÁÑô
}

--Ñ¨Î»Ã»ÓÐÃØ·¨Ê±µÄÍ¼±ê(µ«¼¤»î)
local g_XueWei_Image_NoMifa_wm =  "set:WM_Jingmai1 image:JingMai_Anniu_Jihuo"
local g_XueWei_Image_NoMifa_Select_wm =  "set:WM_Jingmai1 image:JingMai_Anniu_Jihuo1" --Ñ¡ÖÐ
--Ñ¨Î»Ã»ÓÐÃØ·¨Ê±µÄÍ¼±ê(Ã»¼¤»î)
local g_XueWei_Image_NoActive_wm = "set:WM_Jingmai1 image:JingMai_Anniu_Weijihuo"
local g_XueWei_Image_NoActive_Select_wm = "set:WM_Jingmai1 image:JingMai_Anniu_Weijihuo1"--Ñ¡ÖÐ
--Ñ¨Î»ÓÐÃØ·¨¶ÔÓ¦µÄÍ¼±ê
local g_XueWei_Image_Set_wm = {
                              [0] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--Ìì¾®
							  [1] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--Ñô³Ø
							  [2] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--Ñªº£
							  [3] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--»þÃÅ
							  [4] = "set:WM_Jingmai1 image:JingMai_Anniu_Hong",--Æøº£
							  [5] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--ÉñÍ¥
							  [6] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--ÖÁÑô
							  [0+7] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--Ìì¾®
							  [1+7] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--Ñô³Ø
							  [2+7] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--Ñªº£
							  [3+7] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--»þÃÅ
							  [4+7] = "set:WM_Jingmai1 image:JingMai_Anniu_Hong",--Æøº£
							  [5+7] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--ÉñÍ¥
							  [6+7] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--ÖÁÑô
							  [0+14] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--Ìì¾®
							  [1+14] = "set:WM_Jingmai1 image:JingMai_Anniu_Huang",--Ñô³Ø
							  [2+14] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--Ñªº£
							  [3+14] = "set:WM_Jingmai1 image:JingMai_Anniu_Lan",--»þÃÅ
							  [4+14] = "set:WM_Jingmai1 image:JingMai_Anniu_Hong",--Æøº£
							  [5+14] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--ÉñÍ¥
							  [6+14] = "set:WM_Jingmai1 image:JingMai_Anniu_Lv",--ÖÁÑô
}
--ÇÐ»»¾­Âö½Å±¾
g_JingMai_QHJM_ScriptId = 800815
--MF ÊÇ·ñ¿ªÆô¾­Âö·ÖÒ³2 ¾­Âö·ÖÒ³3 Pneuma:GetMF(g_JingMai_MF_OpenFenye2) ~= 1
g_JingMai_MF_OpenFenye2 = 4531
g_JingMai_MF_OpenFenye3 = 4532
g_JingMai_Fenye_1 = 0
g_JingMai_Fenye_2 = 1
g_JingMai_Fenye_3 = 2

function SelfJingMai_PreLoad()

	-- ´ò¿ª½çÃæ
	this:RegisterEvent("OPEN_JINGMAI_PAGE");

	--Àë¿ª³¡¾°£¬×Ô¶¯¹Ø±Õ
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("XUEWEI_UPDATE");

	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	this:RegisterEvent("ADJEST_UI_POS",false)

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("EQUIPGEM_JINJIE_SCORE_CHANGE");

	this:RegisterEvent("UPDATE_WILLGET_MISSION_TRACK");		--Éý¼¶

	this:RegisterEvent("TOGGLE_UPDATE_INFANT"); --×ÓÅ®ÓÐ±ä»¯ Ë¢ÐÂ°´Å¥×´Ì¬

	this:RegisterEvent("FINISH_MISSION");
	
	this:RegisterEvent("MARTIAL_UPDATE",false)
	
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	this:RegisterEvent("SWITCHMENPAI",false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)
	this:RegisterEvent("XUEWEI_FENYE", true)
end

function SelfJingMai_OnLoad()

	XUEWEI_LIST[0] = SelfJingMai_NV1_TianJing --Ìì¾®
	XUEWEI_LIST[1] = SelfJingMai_NV1_YangChi --Ñô³Ø
	XUEWEI_LIST[2] = SelfJingMai_NV1_XueHai --Ñªº£
	XUEWEI_LIST[3] = SelfJingMai_NV1_QiMen --»þÃÅ
	XUEWEI_LIST[4] = SelfJingMai_NV1_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
	XUEWEI_LIST[5] = SelfJingMai_NV1_ShenTing --ÉñÍ¥
	XUEWEI_LIST[6] = SelfJingMai_NV1_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)
	
	XUEWEI_LIST[0+7] = SelfJingMai_NV2_TianJing --Ìì¾®
	XUEWEI_LIST[1+7] = SelfJingMai_NV2_YangChi --Ñô³Ø
	XUEWEI_LIST[2+7] = SelfJingMai_NV2_XueHai --Ñªº£
	XUEWEI_LIST[3+7] = SelfJingMai_NV2_QiMen --»þÃÅ
	XUEWEI_LIST[4+7] = SelfJingMai_NV2_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
	XUEWEI_LIST[5+7] = SelfJingMai_NV2_ShenTing --ÉñÍ¥
	XUEWEI_LIST[6+7] = SelfJingMai_NV2_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)
	
	XUEWEI_LIST[0+14] = SelfJingMai_NV3_TianJing --Ìì¾®
	XUEWEI_LIST[1+14] = SelfJingMai_NV3_YangChi --Ñô³Ø
	XUEWEI_LIST[2+14] = SelfJingMai_NV3_XueHai --Ñªº£
	XUEWEI_LIST[3+14] = SelfJingMai_NV3_QiMen --»þÃÅ
	XUEWEI_LIST[4+14] = SelfJingMai_NV3_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
	XUEWEI_LIST[5+14] = SelfJingMai_NV3_ShenTing --ÉñÍ¥
	XUEWEI_LIST[6+14] = SelfJingMai_NV3_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)
	----------------------------------------------------------------

	XUEWEI_ANIMATE[0] = SelfJingMai_NV1_TianJingAnimate
	XUEWEI_ANIMATE[1] = SelfJingMai_NV1_YangChiAnimate
	XUEWEI_ANIMATE[2] = SelfJingMai_NV1_XueHaiAnimate
	XUEWEI_ANIMATE[3] = SelfJingMai_NV1_QiMenAnimate
	XUEWEI_ANIMATE[4] = SelfJingMai_NV1_TanZhongAnimate
	XUEWEI_ANIMATE[5] = SelfJingMai_NV1_ShenTingAnimate
	XUEWEI_ANIMATE[6] = SelfJingMai_NV1_RenZhongAnimate

	XUEWEI_ANIMATE[0+7] = SelfJingMai_NV2_TianJingAnimate
	XUEWEI_ANIMATE[1+7] = SelfJingMai_NV2_YangChiAnimate
	XUEWEI_ANIMATE[2+7] = SelfJingMai_NV2_XueHaiAnimate
	XUEWEI_ANIMATE[3+7] = SelfJingMai_NV2_QiMenAnimate
	XUEWEI_ANIMATE[4+7] = SelfJingMai_NV2_TanZhongAnimate
	XUEWEI_ANIMATE[5+7] = SelfJingMai_NV2_ShenTingAnimate
	XUEWEI_ANIMATE[6+7] = SelfJingMai_NV2_RenZhongAnimate

	XUEWEI_ANIMATE[0+14] = SelfJingMai_NV3_TianJingAnimate
	XUEWEI_ANIMATE[1+14] = SelfJingMai_NV3_YangChiAnimate
	XUEWEI_ANIMATE[2+14] = SelfJingMai_NV3_XueHaiAnimate
	XUEWEI_ANIMATE[3+14] = SelfJingMai_NV3_QiMenAnimate
	XUEWEI_ANIMATE[4+14] = SelfJingMai_NV3_TanZhongAnimate
	XUEWEI_ANIMATE[5+14] = SelfJingMai_NV3_ShenTingAnimate
	XUEWEI_ANIMATE[6+14] = SelfJingMai_NV3_RenZhongAnimate

	XUEWEI_MASK[0] = SelfJingMai_NV1_TianJing_Mask
	XUEWEI_MASK[1] = SelfJingMai_NV1_YangChi_Mask
	XUEWEI_MASK[2] = nil
	XUEWEI_MASK[3] = nil
	XUEWEI_MASK[4] = SelfJingMai_NV1_TanZhong_Mask
	XUEWEI_MASK[5] = nil
	XUEWEI_MASK[6] = nil

	XUEWEI_MASK[0+7] = SelfJingMai_NV2_TianJing_Mask
	XUEWEI_MASK[1+7] = SelfJingMai_NV2_YangChi_Mask
	XUEWEI_MASK[2+7] = nil
	XUEWEI_MASK[3+7] = nil
	XUEWEI_MASK[4+7] = SelfJingMai_NV2_TanZhong_Mask
	XUEWEI_MASK[5+7] = nil
	XUEWEI_MASK[6+7] = nil

	XUEWEI_MASK[0+14] = SelfJingMai_NV3_TianJing_Mask
	XUEWEI_MASK[1+14] = SelfJingMai_NV3_YangChi_Mask
	XUEWEI_MASK[2+14] = nil
	XUEWEI_MASK[3+14] = nil
	XUEWEI_MASK[4+14] = SelfJingMai_NV3_TanZhong_Mask
	XUEWEI_MASK[5+14] = nil
	XUEWEI_MASK[6+14] = nil

	XUEWEI_MASK_MAN[0] = SelfJingMai_NAN1_TianJing_Mask
	XUEWEI_MASK_MAN[1] = SelfJingMai_NAN1_YangChi_Mask
	XUEWEI_MASK_MAN[2] = nil
	XUEWEI_MASK_MAN[3] = nil
	XUEWEI_MASK_MAN[4] = SelfJingMai_NAN1_TanZhong_Mask
	XUEWEI_MASK_MAN[5] = nil
	XUEWEI_MASK_MAN[6] = nil

	XUEWEI_MASK_MAN[0+7] = SelfJingMai_NAN2_TianJing_Mask
	XUEWEI_MASK_MAN[1+7] = SelfJingMai_NAN2_YangChi_Mask
	XUEWEI_MASK_MAN[2+7] = nil
	XUEWEI_MASK_MAN[3+7] = nil
	XUEWEI_MASK_MAN[4+7] = SelfJingMai_NAN2_TanZhong_Mask
	XUEWEI_MASK_MAN[5+7] = nil
	XUEWEI_MASK_MAN[6+7] = nil

	XUEWEI_MASK_MAN[0+14] = SelfJingMai_NAN3_TianJing_Mask
	XUEWEI_MASK_MAN[1+14] = SelfJingMai_NAN3_YangChi_Mask
	XUEWEI_MASK_MAN[2+14] = nil
	XUEWEI_MASK_MAN[3+14] = nil
	XUEWEI_MASK_MAN[4+14] = SelfJingMai_NAN3_TanZhong_Mask
	XUEWEI_MASK_MAN[5+14] = nil
	XUEWEI_MASK_MAN[6+14] = nil


	XUEWEI_ANIMATE_ENHANSE[0] = SelfJingMai_NV1_TianJingAnimate1
	XUEWEI_ANIMATE_ENHANSE[1] = SelfJingMai_NV1_YangChiAnimate1
	XUEWEI_ANIMATE_ENHANSE[2] = SelfJingMai_NV1_XueHaiAnimate1
	XUEWEI_ANIMATE_ENHANSE[3] = SelfJingMai_NV1_QiMenAnimate1
	XUEWEI_ANIMATE_ENHANSE[4] = SelfJingMai_NV1_TanZhongAnimate1
	XUEWEI_ANIMATE_ENHANSE[5] = SelfJingMai_NV1_ShenTingAnimate1
	XUEWEI_ANIMATE_ENHANSE[6] = SelfJingMai_NV1_RenZhongAnimate1

	XUEWEI_ANIMATE_ENHANSE[0+7] = SelfJingMai_NV2_TianJingAnimate1
	XUEWEI_ANIMATE_ENHANSE[1+7] = SelfJingMai_NV2_YangChiAnimate1
	XUEWEI_ANIMATE_ENHANSE[2+7] = SelfJingMai_NV2_XueHaiAnimate1
	XUEWEI_ANIMATE_ENHANSE[3+7] = SelfJingMai_NV2_QiMenAnimate1
	XUEWEI_ANIMATE_ENHANSE[4+7] = SelfJingMai_NV2_TanZhongAnimate1
	XUEWEI_ANIMATE_ENHANSE[5+7] = SelfJingMai_NV2_ShenTingAnimate1
	XUEWEI_ANIMATE_ENHANSE[6+7] = SelfJingMai_NV2_RenZhongAnimate1

	XUEWEI_ANIMATE_ENHANSE[0+14] = SelfJingMai_NV3_TianJingAnimate1
	XUEWEI_ANIMATE_ENHANSE[1+14] = SelfJingMai_NV3_YangChiAnimate1
	XUEWEI_ANIMATE_ENHANSE[2+14] = SelfJingMai_NV3_XueHaiAnimate1
	XUEWEI_ANIMATE_ENHANSE[3+14] = SelfJingMai_NV3_QiMenAnimate1
	XUEWEI_ANIMATE_ENHANSE[4+14] = SelfJingMai_NV3_TanZhongAnimate1
	XUEWEI_ANIMATE_ENHANSE[5+14] = SelfJingMai_NV3_ShenTingAnimate1
	XUEWEI_ANIMATE_ENHANSE[6+14] = SelfJingMai_NV3_RenZhongAnimate1

	-- ±£´æ½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
	g_XueWei_Frame_UnifiedXPosition	= SelfJingMai_Frame : GetProperty("UnifiedXPosition");
	g_XueWei_Frame_UnifiedYPosition	= SelfJingMai_Frame : GetProperty("UnifiedYPosition");

	--ÆÁ±Î Òþ²ØÇÐ»»¾­Âö¸½½üµÄ¿Ø¼þ
	SelfJingMai_NAN1Watch_Frame_sub:Hide()
	SelfJingMai_NAN1_Btn:Hide()
	SelfJingMai_NV1Watch_Frame_sub:Hide()
	SelfJingMai_NV1_Btn:Hide()
	SelfJingMai_NAN2Watch_Frame_sub:Hide()
	SelfJingMai_NAN2_Btn:Hide()
	SelfJingMai_NV2Watch_Frame_sub:Hide()
	SelfJingMai_NV2_Btn:Hide()
	SelfJingMai_NAN3Watch_Frame_sub:Hide()
	SelfJingMai_NAN3_Btn:Hide()
	SelfJingMai_NV3Watch_Frame_sub:Hide()
	SelfJingMai_NV3_Btn:Hide()
end

-- OnEvent
function SelfJingMai_OnEvent(event)
	--PushDebugMessage(event)
	if ( event == "UPDATE_WILLGET_MISSION_TRACK" ) or (event=="TOGGLE_UPDATE_INFANT")  or (event == "FINISH_MISSION")  then
		local nLevel =Player:GetLevel()
		SelfJingMai_Refresh_Page_Button(nLevel)
	end
	
	if ( event == "SWITCHMENPAI" ) then
		Animate_Update()
	end
	if ( event == "OPEN_JINGMAI_PAGE" ) then

	    if(this:IsVisible()) then
			if(arg0 == "dontclose") then
				Player:LuaFnSetCurrentJingMaiPage(g_JingMai_FenYe) --Ê¹ÓÃÃØ·¨Ê±ÉèÖÃÒ»´Îµ±Ç°Ò³
				if g_JingMai_FenYe == g_JingMai_Fenye_1 then
					--SelfJingMai_FenYe1:SetProperty("Selected", "True");
				elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
					--SelfJingMai_FenYe2:SetProperty("Selected", "True");
				elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
					--SelfJingMai_FenYe3:SetProperty("Selected", "True");
				end
			else
				this:Hide();
				return;
			end
		else
			g_JingMai_FenYe = GetJingMaiFenYeFlag() --´ò¿ª¾­ÂöÒ³ÃæÊ±Ä¬ÈÏÒÑ¼¤»îÒ³
			if g_JingMai_FenYe == nil or g_JingMai_FenYe < g_JingMai_Fenye_1 or g_JingMai_FenYe > g_JingMai_Fenye_3 then
				g_JingMai_FenYe = g_JingMai_Fenye_1
			end
			if SelfJingMai_IsOnlyFenYe1() == 1 then --2 3Ò³¶¼Ã»½âËø£¬Ò²¾ÍÊÇÖ»ÓÐµÚÒ»Ò³
				g_JingMai_FenYe = g_JingMai_Fenye_1
			end
			--PushDebugMessage(g_JingMai_FenYe)
			Player:LuaFnSetCurrentJingMaiPage(g_JingMai_FenYe) --´ò¿ª¾­Âö½çÃæÉèÖÃÒ»´Îµ±Ç°Ò³
		end
		
		SelfJingMai_LoadControl()

		--Òþ²ØËùÓÐ¶¯»­
		for jj=0,6+14 do
			XUEWEI_ANIMATE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_ENHANSE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN_ENHANSE[jj]:SetProperty("Visible", "False")
			if XUEWEI_MASK_MAN[jj] ~= nil then
				XUEWEI_MASK_MAN[jj]:SetProperty("Visible", "False")
			end
			if XUEWEI_MASK[jj] ~= nil then
				XUEWEI_MASK[jj]:SetProperty("Visible", "False")
			end
		end

		local iSexy = Player:GetMySex()
		
		SelfJingMai_fenye_update(iSexy)
		if iSexy == 1 then
			--SelfJingMai_NAN1_BEIJING1:Show();
            if SystemSetup:IsClassic() == 1 then
    			--SelfJingMai_NAN1_BEIJING2:Show()
            end

			--SelfJingMai_NV1_BEIJING1:Hide()
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NV1_BEIJING2:Hide()
            end

			for i=0,6+14 do
				XUEWEI_LIST[i]:Hide()
				XUEWEI_LIST_NAN[i]:Show()
			end
		else
			--SelfJingMai_NAN1_BEIJING1:Hide();
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NAN1_BEIJING2:Hide()
            end

			--SelfJingMai_NV1_BEIJING1:Show()
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NV1_BEIJING2:Show()
            end

			for i=0,6+14 do
				XUEWEI_LIST[i]:Show()
				XUEWEI_LIST_NAN[i]:Hide()
			end
		end

	    local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	    if(selfUnionPos ~= nil) then
			if arg0 == "dontclose" then
				Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
			else
				SelfJingMai_Frame:SetProperty("UnifiedPosition", selfUnionPos);
			end
    	end

		XUEWEI_SELECT = -1;
		
		this:Show();
		XueWei_Update()
		if arg0 == "dontclose" then
			Animate_Update()
		end
		if Player:LuaFnIsUsingMifa() == 1 then--´¦ÓÚÊ¹ÓÃÃØ·¨µÀ¾ß×¼±¸ÏâÇ¶Ñ¨Î»×´Ì¬Ê±£¬³öÑ¨Î»bling¶¯»­
			Animate_Update()
		end
		XueWei_SetSelectState()
		XueWei_SetTabState()

		local nLevel =Player:GetLevel()
		SelfJingMai_Refresh_Page_Button(nLevel)
	end

	if( event == "HIDE_ON_SCENE_TRANSED") then
		this:Hide();
		return;
	end
	

	if( event == "XUEWEI_FENYE") then
		
		g_JingMai_FenYe = tonumber(arg0)
		SelfJingMai_FenYe()
		return;
	end
	if( event == "XUEWEI_UPDATE" ) then

		SelfJingMai_LoadControl()
		--Ó°²ØËùÓÐ¶¯»­
		for jj=0,6+14 do
			XUEWEI_ANIMATE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_ENHANSE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN_ENHANSE[jj]:SetProperty("Visible", "False")
		end

		local iSexy = Player:GetMySex()
		SelfJingMai_fenye_update(iSexy)
		if iSexy == 1 then
			--SelfJingMai_NAN1_BEIJING1:Show();
            if SystemSetup:IsClassic() == 1 then
			  --SelfJingMai_NAN1_BEIJING2:Show();
            end

			--SelfJingMai_NV1_BEIJING1:Hide()
            if SystemSetup:IsClassic() == 1 then
			   -- SelfJingMai_NV1_BEIJING2:Hide()
            end

			for i=0,6+14 do
				XUEWEI_LIST[i]:Hide()
				XUEWEI_LIST_NAN[i]:Show()
			end
		else
			----SelfJingMai_NAN1_BEIJING1:Hide();
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NAN1_BEIJING2:Hide();
            end

			--SelfJingMai_NV1_BEIJING1:Show()
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NV1_BEIJING2:Show()
            end

			for i=0,6+14 do
				XUEWEI_LIST[i]:Show()
				XUEWEI_LIST_NAN[i]:Hide()
			end
		end


		XueWei_Update()
		if Player:LuaFnIsUsingMifa() == 1 then--´¦ÓÚÊ¹ÓÃÃØ·¨µÀ¾ß×¼±¸ÏâÇ¶Ñ¨Î»×´Ì¬Ê±£¬³öÑ¨Î»bling¶¯»­
			Animate_Update()
		end

		--ÊÇ·ñÒª²¥·Å´òÉÏµÄ¶¯»­
		local nxueweiindex = tonumber(arg0)
		if nxueweiindex ~= -1 then
			if iSexy == 1 then --ÄÐµÄ
				if XUEWEI_ANIMATE_NAN_ENHANSE[nxueweiindex] ~= nil then
					XUEWEI_ANIMATE_NAN_ENHANSE[nxueweiindex]:SetProperty("Visible", "True")
				end
			else
				if XUEWEI_ANIMATE_ENHANSE[nxueweiindex] ~= nil then
					XUEWEI_ANIMATE_ENHANSE[nxueweiindex]:SetProperty("Visible", "True")
				end
			end
		end

		XueWei_SetSelectState()
	end

	-- ÓÎÏ·´°¿Ú³ß´ç·¢ÉúÁË±ä»¯
	if (event == "ADJEST_UI_POS" ) then
		-- ¸üÐÂ¾­Âö½çÃæÎ»ÖÃ
		JingMai_Frame_On_ResetPos()

	-- ÓÎÏ··Ö±æÂÊ·¢ÉúÁË±ä»¯
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		-- ¸üÐÂ¾­Âö½çÃæÎ»ÖÃ
		JingMai_Frame_On_ResetPos()
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 111008) then
		--´ò¿ª²¢Ôö¼Ótips
		SelfJingMai_LoadControl()

		--Ó°²ØËùÓÐ¶¯»­
		for jj=0,6+14 do
			XUEWEI_ANIMATE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_ENHANSE[jj]:SetProperty("Visible", "False")
			XUEWEI_ANIMATE_NAN_ENHANSE[jj]:SetProperty("Visible", "False")
		end

		local iSexy = Player:GetMySex()
		
		SelfJingMai_fenye_update(iSexy)
		if iSexy == 1 then
			--SelfJingMai_NAN1_BEIJING1:Show();
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NAN1_BEIJING2:Show();
            end

			--SelfJingMai_NV1_BEIJING1:Hide()
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NV1_BEIJING2:Hide()
            end

			for i=0,6+14 do
				XUEWEI_LIST[i]:Hide()
				XUEWEI_LIST_NAN[i]:Show()
			end
		else
			--SelfJingMai_NAN1_BEIJING1:Hide();
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NAN1_BEIJING2:Hide();
            end

			--SelfJingMai_NV1_BEIJING1:Show()
            if SystemSetup:IsClassic() == 1 then
			    --SelfJingMai_NV1_BEIJING2:Show()
            end

			for i=0,6+14 do
				XUEWEI_LIST[i]:Show()
				XUEWEI_LIST_NAN[i]:Hide()
			end
		end

	    local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	    if(selfUnionPos ~= nil) then
			SelfJingMai_Frame:SetProperty("UnifiedPosition", selfUnionPos);
    	end

		XUEWEI_SELECT = -1;
		
		this:Show();
		XueWei_Update()
		XueWei_SetSelectState()
		XueWei_SetTabState()

		--¿ªÆôtips
		local fX = 0
        local fY = 0
		if iSexy == 1 then
			fX, fY = this:GetChildOffset("SelfJingMai_NAN1_TianJing")
		else
			fX, fY = this:GetChildOffset("SelfJingMai_TianJing")
		end
		fX = fX + 27
	--	fY = fY + 10
		OpenFreshManGuide(1, 22, fX, fY, "SelfJingMai", "northeast")
	end

	if (event == "EQUIPGEM_JINJIE_SCORE_CHANGE") then
		if this:IsVisible() then
			JingMai_ShowGemScore()
		end
	end
	
	if(event == "MARTIAL_UPDATE"  or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SelfJingMai_RefreshWuYiTip()
	end

	if event == "UPDATE_TOY_TIP" then
		SelfJingMai_RefreshOtherInfoTip()
	end

end

function SelfJingMai_OnMoved()
    if "SelfJingMai" == GetFreshManGuideOwner() then --µ±±¾½çÃæshow²¢ÇÒÒýµ¼uiÖ¸Ïò±¾½çÃæ,²ÅÐèÒªÏìÓ¦
		OpenFreshManGuide(2, -1, -1, -1)
    end
end

function JingMai_SelfEquip_Page_Switch()

	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	OpenEquip(1);
	this:Hide();
end

function JingMai_Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	TogglePetPage();
	this:Hide();
end

--ÉñÄ¾Íõ¶¦
function JingMai_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	local bRet = OpenShenDingPage();
	if bRet == 1 then
		this:Hide()
	end
end

function JingMai_Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	OpenRidePage();
	this:Hide();
end

function JingMai_SelfData_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	SystemSetup:OpenPrivatePage("self");
	this:Hide();
end

function JingMai_Xiulian_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	XiuLianPage();
	this:Hide();
end

function JingMai_SelfJingMai_Page_Switch()
	SelfJingMai_JingMaiInfo:SetCheck(1)
end

function JingMai_OtherInfo_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);

	OtherInfoPage();
	this:Hide();
end

function JingMai_Wuhun_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	ToggleWuhunPage();
	this:Hide();
end

function XueWei_SetTabState()
	SelfJingMai_Equip:SetCheck(0)
	SelfJingMai_SelfData:SetCheck(0)
	SelfJingMai_Miji:SetCheck(0)
	SelfJingMai_Pet:SetCheck(0)
	SelfJingMai_Wuhun:SetCheck(0)
	SelfJingMai_Xiulian:SetCheck(0)
	SelfJingMai_Ride:SetCheck(0)
	SelfJingMai_JingMaiInfo:SetCheck(1)
	SelfJingMai_OtherInfo:SetCheck(0)
end


function JingMai_XueWei_Clicked(nIndex)
	if(nIndex < 21 and nIndex >= 0) then
		local theAction = EnumAction(nIndex, "xueweiinfo")
		if(theAction:GetID() ~= 0) then
			XUEWEI_SELECT = nIndex
			--XueWei_Selected_Update()
			XueWei_Update()
			XueWei_SetSelectState()

			local iSexy = Player:GetMySex()
			if iSexy == 1 then
				XUEWEI_LIST_NAN[nIndex]:DoSubAction()
			else
				XUEWEI_LIST[nIndex]:DoSubAction()
			end
		end
	end
end


--¶¯»­µÄ¸üÐÂ
function Animate_Update()
	--È¡µ±Ç°Ê¹ÓÃÃØ·¨ÐèÒª¼¤»îµÄÑ¨Î»¶¯»­
	--¼øÓÚÔÛ·µ»Ø±íµÄ±»·ÏÁË£¬Õâ¸öº¯Êý¾Í·µ»ØËùÓÐÑ¨Î»×´Ì¬
	local xw0,xw1,xw2,xw3,xw4,xw5,xw6,xw7,xw8,xw9,xw10,xw11,xw12,xw13,xw14,xw15,xw16,xw17,xw18,xw19,xw20 = Player:GetMifaActiveXueWei()
	--PushDebugMessage("xw0="..xw0.." xw15="..xw15)
	local tmplist = {}
	tmplist[0] = xw0
	tmplist[1] = xw1
	tmplist[2] = xw2
	tmplist[3] = xw3
	tmplist[4] = xw4
	tmplist[5] = xw5
	tmplist[6] = xw6

	tmplist[0+7] = xw7
	tmplist[1+7] = xw8
	tmplist[2+7] = xw9
	tmplist[3+7] = xw10
	tmplist[4+7] = xw11
	tmplist[5+7] = xw12
	tmplist[6+7] = xw13

	tmplist[0+14] = xw14
	tmplist[1+14] = xw15
	tmplist[2+14] = xw16
	tmplist[3+14] = xw17
	tmplist[4+14] = xw18
	tmplist[5+14] = xw19
	tmplist[6+14] = xw20
	local iSexy = Player:GetMySex()
	for i=0,6+14 do
		if tmplist[i] == 1 then--¼¤»î
			if iSexy == 1 then
				XUEWEI_ANIMATE_NAN[i]:SetProperty("Visible", "True")
			else
				XUEWEI_ANIMATE[i]:SetProperty("Visible", "True")
			end
		else --Ã»¼¤»î
			if iSexy == 1 then
				XUEWEI_ANIMATE_NAN[i]:SetProperty("Visible", "False")
			else
				XUEWEI_ANIMATE[i]:SetProperty("Visible", "False")
			end
		end
	end
end



--===============================================
-- ¸üÐÂ
--===============================================
function XueWei_Update()
	local iSexy = Player:GetMySex()
	for i = 0, 6+14 do
		local theAction = EnumAction(i, "xueweiinfo")

		if(theAction:GetID() ~= 0) then
			if iSexy == 1 then
				XUEWEI_LIST_NAN[i] : SetActionItem(theAction:GetID())
			else
				XUEWEI_LIST[i] : SetActionItem(theAction:GetID())
			end
		end
		if XUEWEI_MASK[i] ~= nil then
			XUEWEI_MASK[i]:SetProperty("Visible", "False")
		end
		if XUEWEI_MASK_MAN[i] ~= nil then
			XUEWEI_MASK_MAN[i]:SetProperty("Visible", "False")
		end
		if i==0 or i == 1 or i==4 or
		  (i== 7 or i == 8 or i == 11) or
		  (i== 14 or i == 15 or i == 18)  then
			local MifaMenpai = Player:GetMifaInfo(i, "MenpaiID")
			if MifaMenpai ~= nil and MifaMenpai ~= -1 and MifaMenpai~=Player:GetData("MEMPAI") then
				if iSexy == 1 then
					XUEWEI_MASK_MAN[i]:SetProperty("Visible", "True")
				else
					XUEWEI_MASK[i]:SetProperty("Visible", "True")
				end
			end				
		end

		local MifaName = Player:GetMifaInfo(i, "MifaName")
		if MifaName ~= nil then
			--ËµÃ÷¸ÃÑ¨Î»ÓÐÃØ·¨
			if(SystemSetup:IsClassic() == 1) then
				if iSexy == 1 then
					XUEWEI_LIST_NAN[i]:SetProperty("NormalImage", g_XueWei_Image_Set[i])
					XUEWEI_LIST_NAN[i]:SetProperty("HoverImage", g_XueWei_Image_Set[i])
					XUEWEI_LIST_NAN[i]:SetProperty("PushedImage", g_XueWei_Image_Set[i])
				else
					XUEWEI_LIST[i]:SetProperty("NormalImage", g_XueWei_Image_Set[i])
					XUEWEI_LIST[i]:SetProperty("HoverImage", g_XueWei_Image_Set[i])
					XUEWEI_LIST[i]:SetProperty("PushedImage", g_XueWei_Image_Set[i])
				end
			else
				if iSexy == 1 then
					XUEWEI_LIST_NAN[i]:SetProperty("NormalImage", g_XueWei_Image_Set_wm[i])
					XUEWEI_LIST_NAN[i]:SetProperty("HoverImage", g_XueWei_Image_Set_wm[i])
					XUEWEI_LIST_NAN[i]:SetProperty("PushedImage", g_XueWei_Image_Set_wm[i])
				else
					XUEWEI_LIST[i]:SetProperty("NormalImage", g_XueWei_Image_Set_wm[i])
					XUEWEI_LIST[i]:SetProperty("HoverImage", g_XueWei_Image_Set_wm[i])
					XUEWEI_LIST[i]:SetProperty("PushedImage", g_XueWei_Image_Set_wm[i])
				end
			end
		else
			local nRet = Player:GetMifaInfo(i, "bActived")
			local lTubiao = nil
			if(SystemSetup:IsClassic() == 1) then
				if nRet == 1 then--ÒÑ¾­¼¤»î
					if i == XUEWEI_SELECT then--Ñ¡ÖÐ
						lTubiao = g_XueWei_Image_NoMifa_Select
					else
						lTubiao = g_XueWei_Image_NoMifa
					end
				else
					if i == XUEWEI_SELECT then --Ñ¡ÖÐ
						lTubiao = g_XueWei_Image_NoActive_Select
					else
						lTubiao = g_XueWei_Image_NoActive
					end
				end
			else
				if nRet == 1 then--ÒÑ¾­¼¤»î
					if i == XUEWEI_SELECT then--Ñ¡ÖÐ
						lTubiao = g_XueWei_Image_NoMifa_Select_wm
					else
						lTubiao = g_XueWei_Image_NoMifa_wm
					end
				else
					if i == XUEWEI_SELECT then --Ñ¡ÖÐ
						lTubiao = g_XueWei_Image_NoActive_Select_wm
					else
						lTubiao = g_XueWei_Image_NoActive_wm
					end
				end
			end

			if iSexy == 1 then
				XUEWEI_LIST_NAN[i]:SetProperty("NormalImage", lTubiao)
				XUEWEI_LIST_NAN[i]:SetProperty("HoverImage", lTubiao)
				XUEWEI_LIST_NAN[i]:SetProperty("PushedImage", lTubiao)
			else
				XUEWEI_LIST[i]:SetProperty("NormalImage", lTubiao)
				XUEWEI_LIST[i]:SetProperty("HoverImage", lTubiao)
				XUEWEI_LIST[i]:SetProperty("PushedImage", lTubiao)
			end
		end
	end
    XueWei_Selected_Update()
    --ÉèÖÃ½ø½×ÆÀ·Ö
	SelfJingMai_Pingfen_Text:SetText("#{MPJJ_XT_XML_15}") --½ø½×ÆÀ·Ö£º
	local nScore =  Player:GetData("UPGRADE_SCORE")
	SelfJingMai_Vigor:SetText(nScore)
	JingMai_ShowGemScore()

end

--===============================================
-- Ñ¡ÔñÑ¨Î»ºóË¢ÐÂ
--===============================================
function  XueWei_Selected_Update()

	if XUEWEI_SELECT < 0 or XUEWEI_SELECT > 6+14 then
		SelfJingMai_MifaName:SetText("")
		SelfJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_05}")
		SelfJingMai_dis:SetText("#{MPJJ_XT_XML_02}")
		SelfJingMai_Item:SetProperty("Image", "")
		return
	end

	local iSexy = Player:GetMySex()
	local nRet = Player:GetMifaInfo(XUEWEI_SELECT, "bActived")
	local lTubiao = nil
	if(SystemSetup:IsClassic() == 1) then
		if nRet == 1 then--ÒÑ¾­¼¤»î
			lTubiao = g_XueWei_Image_NoMifa_Select
		else
			lTubiao = g_XueWei_Image_NoActive_Select
		end
	else
		if nRet == 1 then--ÒÑ¾­¼¤»î
			lTubiao = g_XueWei_Image_NoMifa_Select_vm
		else
			lTubiao = g_XueWei_Image_NoActive_Select_vm
		end
	end

	--¸ù¾ÝÑ¡Ôñ»ñµÃÃØ·¨ÐÅÏ¢
	local MifaName = Player:GetMifaInfo(XUEWEI_SELECT, "MifaName")
	if MifaName == nil then
		--ËµÃ÷¸ÃÑ¨Î»Ã»ÓÐÃØ·¨
		SelfJingMai_MifaName:SetText("")
	else
		--ÉèÖÃÃØ·¨Ãû×Ö
		SelfJingMai_MifaName:SetText(MifaName)

		if(SystemSetup:IsClassic() == 1) then
			lTubiao = g_XueWei_Image_Set[XUEWEI_SELECT]
		else
			lTubiao = g_XueWei_Image_Set_vm[XUEWEI_SELECT]
		end
	end

	if iSexy == 1 then
		XUEWEI_LIST_NAN[XUEWEI_SELECT]:SetProperty("NormalImage", lTubiao)
		XUEWEI_LIST_NAN[XUEWEI_SELECT]:SetProperty("HoverImage", lTubiao)
		XUEWEI_LIST_NAN[XUEWEI_SELECT]:SetProperty("PushedImage", lTubiao)
	else
		XUEWEI_LIST[XUEWEI_SELECT]:SetProperty("NormalImage", lTubiao)
		XUEWEI_LIST[XUEWEI_SELECT]:SetProperty("HoverImage", lTubiao)
		XUEWEI_LIST[XUEWEI_SELECT]:SetProperty("PushedImage", lTubiao)
	end

	--ÉèÖÃÐ§¹ûÃèÊö
	local MifaXiaoGuo = Player:GetMifaInfo(XUEWEI_SELECT, "MifaXiaoGuo")

	if MifaXiaoGuo ~= nil then
		SelfJingMai_Jinjiexiaoguo:SetText(MifaXiaoGuo)
	else
		local nActived = Player:GetMifaInfo(XUEWEI_SELECT, "bActived")
		if nActived ~= 1 then
			--Èç¹ûÃ»¼¤»î
			if XUEWEI_SELECT == 1 or XUEWEI_SELECT == 2 or XUEWEI_SELECT == 3 or 
			XUEWEI_SELECT == 8 or XUEWEI_SELECT == 9 or XUEWEI_SELECT == 10  or
			XUEWEI_SELECT == 15 or XUEWEI_SELECT == 16 or XUEWEI_SELECT == 17 then
				SelfJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_15}")--Î´¼¤»î£¬ÐèÒªµÚ1¾í10¼¶
			elseif XUEWEI_SELECT == 4 or XUEWEI_SELECT == 5 or XUEWEI_SELECT == 6 or 
			XUEWEI_SELECT == 11 or XUEWEI_SELECT == 12 or XUEWEI_SELECT == 13 or
			XUEWEI_SELECT == 18 or XUEWEI_SELECT == 19 or XUEWEI_SELECT == 20 then
				SelfJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_16}")--Î´¼¤»î£¬ÐèÒªµÚ1,2¾í¶¼20¼¶
			else
				SelfJingMai_Jinjiexiaoguo:SetText("")--Òì³£
			end
		else
			SelfJingMai_Jinjiexiaoguo:SetText("#{MPJJ_XT_110705_05}")
		end
	end

	local ZhengtiMiaosu = Player:GetMifaInfo(XUEWEI_SELECT, "XueWeiShuoMing")
	if ZhengtiMiaosu ~= nil then
		SelfJingMai_dis:SetText(ZhengtiMiaosu)
	else
		SelfJingMai_dis:SetText("#{MPJJ_XT_XML_02}")
	end

	--ÉèÖÃÍ¼±ê
	local IconName = Player:GetMifaInfo(XUEWEI_SELECT, "IconName")
	if IconName == nil then
		--ËµÃ÷¸ÃÑ¨Î»Ã»ÓÐÃØ·¨
		SelfJingMai_Item:SetProperty("Image", "")
	else
		--ÉèÖÃÃØ·¨¼¼ÄÜÍ¼±ê
		local sPos, ePos = string.find(IconName, "_")
		if sPos ~= nil then
			local filename = string.sub(IconName, 0, sPos-1)
			local value = string.format("set:%s image:%s", filename, IconName)
			SelfJingMai_Item:SetProperty("Image", value)
		else
			SelfJingMai_Item:SetProperty("Image", "")
		end
	end

end
--===============================================
-- ÉèÖÃÑ¡ÖÐ×´Ì¬
--===============================================
function XueWei_SetSelectState()
	local iSexy = Player:GetMySex()
	for i=0,6+14 do
  	  if(i == XUEWEI_SELECT) then
	      if iSexy == 1 then
			XUEWEI_LIST_NAN[i]:SetPushed(1)
		  else
			XUEWEI_LIST[i]:SetPushed(1)
		  end
  	  else
		  if iSexy == 1 then
			XUEWEI_LIST_NAN[i]:SetPushed(0)
		  else
			XUEWEI_LIST[i]:SetPushed(0)
		  end

  	  end
	end
end

--================================================
-- »Ö¸´½çÃæµÄÄ¬ÈÏÏà¶ÔÎ»ÖÃ
--================================================
function JingMai_Frame_On_ResetPos()
	SelfJingMai_Frame : SetProperty("UnifiedXPosition", g_XueWei_Frame_UnifiedXPosition);
	SelfJingMai_Frame : SetProperty("UnifiedYPosition", g_XueWei_Frame_UnifiedYPosition);

end

--===============================================
-- ¹Ø±Õ
--===============================================
function SelfJingMai_CloseUI()
	this:Hide()
	local page = GetJingMaiFenYeFlag()
	Player:LuaFnSetCurrentJingMaiPage(page)--¹Ø±Õ½çÃæÊ±ÉèÖÃÒ»ÏÂµ±Ç°¾­ÂöÒ³,ÒòÎª´ò¿ª½çÃæÊ±Ä¬ÈÏ¿ªÆô¼¤»îµÄ¾­ÂöÒ³£¬ËùÒÔ¹Ø±ÕÊ±Ò²¸øËûÉèÖÃ³É¼¤»îµÄ¾­ÂöÒ³¡£
	if "SelfJingMai" == GetFreshManGuideOwner() then
        CloseFreshManGuide()      --µ±Òýµ¼uiÖ¸Ïò±¾½çÃæ,²ÅÐèÒªÏìÓ¦
    end
end

function JingMai_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Pneuma:ToggleZhenYuanPage();
	if bRet == 1 then
		this:Hide()
	end
end

function JingMai_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenMijiPage();
	if bRet == 1 then
		this:Hide()
	end
end


function JingMai_ShowGemScore()

	local nGemScore = Player:GetData("EQUIPGEMJINJIESCORE")
	local nGemScoreNextLevel = 0
	local nGemScoreLevel = 0
	local nGemEffect = "0"
	local nGemEffectNextLevel = "0"
	if nGemScore < 960 then
		nGemScoreLevel = 0
		nGemScoreNextLevel = 960
		nGemEffect = "0"
		nGemEffectNextLevel = "2"
	elseif nGemScore < 1280 then
		nGemScoreLevel = 1
		nGemScoreNextLevel = 1280
		nGemEffect = "2"
		nGemEffectNextLevel = "4"
	elseif nGemScore < 1920 then
		nGemScoreLevel = 2
		nGemScoreNextLevel = 1920
		nGemEffect = "4"
		nGemEffectNextLevel = "7"
	elseif nGemScore < 3200 then
		nGemScoreLevel = 3
		nGemScoreNextLevel = 3200
		nGemEffect = "7"
		nGemEffectNextLevel = "10"
	else
		nGemScoreLevel = 4
		nGemScoreNextLevel = 5120
		nGemEffect = "10"
		nGemEffectNextLevel = "10"
	end
	SelfJingMai_ShuZhi:SetText("#cfff263"..tostring(nGemScore).."/"..tostring(nGemScoreNextLevel))
	SelfJingMai_ShuZhi1:SetText("#cfff263"..tostring(nGemScoreLevel))
	nGemEffectStr = ScriptGlobal_Format("#{BSZJPF_130311_18}",nGemEffect,nGemEffect)
	SelfJingMai_Effect_Text:SetText(nGemEffectStr)

	SelfJingMai_ShuZhi:SetToolTip("#{BSZJPF_130311_19}");
	if nGemScoreLevel < 3 then
		local strTemp = ScriptGlobal_Format("#{BSZJPF_130311_20}",tostring(nGemScoreNextLevel - nGemScore))
		SelfJingMai_GemJinJieLevel_Text:SetToolTip(strTemp)
		SelfJingMai_ShuZhi1:SetToolTip(strTemp)
		strTemp = ScriptGlobal_Format("#{BSZJPF_130311_22}",nGemEffectNextLevel,nGemEffectNextLevel)
		SelfJingMai_Effect_Text:SetToolTip(strTemp)
	else
		SelfJingMai_GemJinJieLevel_Text:SetToolTip("#{BSZJPF_130311_21}")
		SelfJingMai_ShuZhi1:SetToolTip("#{BSZJPF_130311_21}")
		local strTemp = ScriptGlobal_Format("#{BSZJPF_130311_23}",nGemEffect,nGemEffect)
		SelfJingMai_Effect_Text:SetToolTip(strTemp)
	end
end

function JingMai_Infant_Switch()
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = Infant:ToggleInfantPage();
	if bRet == 1 then
		this:Hide()
	end
end

function SelfJingMai_JueWei_Page_Switch()
	-- µÈ¼¶ÏÞÖÆ
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" );
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	local bRet = OpenJunXianPage();
	if ( bRet == 1 ) then
		this:Hide();
	end
end

function SelfJingMai_OpenBaoJian()

	local nLevel =Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{ZZZB_150811_114}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	Lua_OpenFiveElementsPage()

end

function SelfJingMai_Refresh_Page_Button( nLevel)

	--Éñ¶¦
	if ( nLevel < 15 ) then
		SelfJingMai_ShenDing:Disable()
		SelfJingMai_ShenDing_tips:Show()
	--	SelfJingMai_ShenDing:SetToolTip("#{RWYQ_150707_07}")
	else
		SelfJingMai_ShenDing:Enable()
		SelfJingMai_ShenDing_tips:Hide()
	end
	--×ÓÅ®
	local InfantCount = Infant:GetInfantCount();
	if ( nLevel < 50 ) or InfantCount<=0 then
		SelfJingMai_Infant:Disable()
		SelfJingMai_Infant_tips:Show()
	--	SelfJingMai_Infant:SetToolTip("#{RWYQ_150707_01}")
	else
		SelfJingMai_Infant:Enable()
		SelfJingMai_Infant_tips:Hide()
	end
	--Îä»ê
--	if ( nLevel < 65 ) then
--		SelfJingMai_Wuhun:Disable()
--		SelfJingMai_Wuhun_tips:Show()
	--	SelfJingMai_Wuhun:SetToolTip("#{RWYQ_150707_02}")
--	else
		SelfJingMai_Wuhun:Enable()
		SelfJingMai_Wuhun_tips:Hide()
--	end
	--ÐÞÁ¶
	if ( nLevel < 70 ) then
		SelfJingMai_Xiulian:Disable()
		SelfJingMai_Xiulian_tips:Show()
	--	SelfJingMai_Xiulian:SetToolTip("#{RWYQ_150707_03}")
	else
		SelfJingMai_Xiulian:Enable()
		SelfJingMai_Xiulian_tips:Hide()
	end
	--ÃØ¼®
	local ret=DataPool:Lua_IsMissionHaveDone(1651)
	if ( nLevel < 75 ) or ret==0 then
		SelfJingMai_Miji:Disable()
		SelfJingMai_Miji_tips:Show()
	--	SelfJingMai_Miji:SetToolTip("#{RWYQ_150707_04}")
	else
		SelfJingMai_Miji:Enable()
		SelfJingMai_Miji_tips:Hide()
	end
	--ÕæÔª
	local ret=DataPool:Lua_IsMissionHaveDone(1600)
	if ( nLevel < 40 ) or ret==0 then
		SelfJingMai_ZhenYuan:Disable()
		SelfJingMai_ZhenYuan_tips:Show()
	--	SelfJingMai_ZhenYuan:SetToolTip("#{RWYQ_150707_05}")
	else
		SelfJingMai_ZhenYuan:Enable()
		SelfJingMai_ZhenYuan_tips:Hide()
	end
	--ÏÀÓ¡
	if ( nLevel < 85 ) then
		SelfJingMai_JueWei:Disable()
		SelfJingMai_JueWei_tips:Show()
	--	SelfJingMai_JueWei:SetToolTip("#{RWYQ_150707_08}")
	else
		SelfJingMai_JueWei:Enable()
		SelfJingMai_JueWei_tips:Hide()
	end
	--¾­Âö
	local ret=DataPool:Lua_IsMissionHaveDone(1554)
	if ( nLevel < 90 ) or ret==0  then
		SelfJingMai_JingMaiInfo:Disable()
		SelfJingMai_JingMaiInfo_tips:Show()
	--	SelfJingMai_JingMai:SetToolTip("#{RWYQ_150707_06}")
	else
		SelfJingMai_JingMaiInfo:Enable()
		SelfJingMai_JingMaiInfo_tips:Hide()
	end

	if ( nLevel < 85 ) then
		SelfJingMai_BaoJian:Disable()
		SelfJingMai_BaoJian_tips:Show()
	else
		SelfJingMai_BaoJian:Enable()
		SelfJingMai_BaoJian_tips:Hide()
	end
	--ÎäÒâ
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nLevel >= 85) then
		SelfJingMai_WuYi:Enable()
		SelfJingMai_WuYi_tips:Hide()
	else
		SelfJingMai_WuYi:Disable()
		SelfJingMai_WuYi_tips:Show()
	end
	SelfJingMai_RefreshWuYiTip()
	--¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
	if(DataPool:Lua_IsMissionHaveDone(1950) == 1) then
		SelfJingMai_ShenQi:Enable()
		SelfJingMai_ShenQi_tips:Hide()
	else
		SelfJingMai_ShenQi:Disable()
		SelfJingMai_ShenQi_tips:Show()
	end
	SelfJingMai_RefreshOtherInfoTip()
	
	if nLevel >= 85 and DataPool:Lua_IsMissionHaveDone(1564) == 1 then
		SelfJingMai_Armor:Enable()
		SelfJingMai_Armor_tips:Hide()
	else
		SelfJingMai_Armor:Disable()
		SelfJingMai_Armor_tips:Show()
	end
end

function SelfJingMai_OpenWuYi()
	local nLevel =Player:GetLevel()
	if(MaritialSys:HasFinishWuYiMisson() ~= 1 or nLevel < 85) then
		PushDebugMessage("Chßa m· H® Th¯ng Võ Ý")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("MARTIAL_SHOWWUYI")
end

-- ¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
function SelfJingMai_OpenShenQi()
	local nLevel =Player:GetLevel()
	if(DataPool:Lua_IsMissionHaveDone(1950) ~= 1) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1);
	--PushEvent("SUPERWEAPONDIYSKILL_OPENUI")	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function SelfJingMai_RefreshWuYiTip()
	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
	local nLastTip = MaritialSys:GetLastDayMonsterTip()
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
		SelfJingMai_WuYi_Buttontips:Show()
	else
		SelfJingMai_WuYi_Buttontips:Hide()
	end
end

function SelfJingMai_RefreshOtherInfoTip()
	local flag = 0
	if Exterior:LuaFnIsHaveToyShowTip() == 1 then
		flag = 1
	end
	
	if flag == 1 then
		SelfJingMai_OtherInfo_ButtonTips:Show()
	else
		SelfJingMai_OtherInfo_ButtonTips:Hide()
	end
end

--ÄÚ¼×
function SelfJingMai_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	
	if DataPool:Lua_IsMissionHaveDone(1564) ~= 1 then
		PushDebugMessage("#{NJBZ_220816_14}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfJingMai_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenUnderArmour("self")
end

function SelfJingMai_FenYe()
	Player:LuaFnSetCurrentJingMaiPage(g_JingMai_FenYe)--Ë¢ÐÂÊ±ÉèÖÃÒ»ÏÂµ±Ç°¾­ÂöÒ³
	--Ó°²ØËùÓÐ¶¯»­
	for jj=0,6+14 do
		XUEWEI_ANIMATE[jj]:SetProperty("Visible", "False")
		XUEWEI_ANIMATE_NAN[jj]:SetProperty("Visible", "False")
		XUEWEI_ANIMATE_ENHANSE[jj]:SetProperty("Visible", "False")
		XUEWEI_ANIMATE_NAN_ENHANSE[jj]:SetProperty("Visible", "False")
	end
	local iSexy = Player:GetMySex()
	
	SelfJingMai_fenye_update(iSexy)
	if iSexy == 1 then
		--SelfJingMai_NAN1_BEIJING1:Show();
		if SystemSetup:IsClassic() == 1 then
			--SelfJingMai_NAN1_BEIJING2:Show();
		end

		--SelfJingMai_NV1_BEIJING1:Hide()
		if SystemSetup:IsClassic() == 1 then
			--SelfJingMai_NV1_BEIJING2:Hide()
		end

		for i=0,6+14 do
			XUEWEI_LIST[i]:Hide()
			XUEWEI_LIST_NAN[i]:Show()
		end
	else
		--SelfJingMai_NAN1_BEIJING1:Hide();
		if SystemSetup:IsClassic() == 1 then
			--SelfJingMai_NAN1_BEIJING2:Hide();
		end

		--SelfJingMai_NV1_BEIJING1:Show()
		if SystemSetup:IsClassic() == 1 then
			--SelfJingMai_NV1_BEIJING2:Show()
		end

		for i=0,6+14 do
			XUEWEI_LIST[i]:Show()
			XUEWEI_LIST_NAN[i]:Hide()
		end
	end
	--È¥µôÇÐ»»¾­ÂöÒ³Ê±»á±ä¶¯Î»ÖÃ
	--local selfUnionPos = Variable:GetVariable("SelfUnionPos");
	--if(selfUnionPos ~= nil) then
	--	SelfJingMai_Frame:SetProperty("UnifiedPosition", selfUnionPos);
	--end

	XUEWEI_SELECT = -1;

	XueWei_Update()

	XueWei_SetSelectState()
	XueWei_SetTabState()

	if Player:LuaFnIsUsingMifa() == 1 then--´¦ÓÚÊ¹ÓÃÃØ·¨µÀ¾ß×¼±¸ÏâÇ¶Ñ¨Î»×´Ì¬Ê±£¬³öÑ¨Î»bling¶¯»­
		Animate_Update()
	end
end
function SelfJingMai_FenYe1_function()
	--¼Ó¸öÅÐ¶Ï
	--local nLevel = Player:GetLevel();
    --if nLevel < 90 then        
	--	PushDebugMessage("#{JMQH_230829_8}")
	--	return
    --end
	--local ret=DataPool:Lua_IsMissionHaveDone(1554)
	--if ret==0 then
	--	PushDebugMessage("#{JMQH_230829_9}")
	--	return
	--end
	--g_JingMai_FenYe = g_JingMai_Fenye_1
	--SelfJingMai_FenYe()
end
function SelfJingMai_FenYe2_function()
	--¼Ó¸öÅÐ¶Ï
	--local nLevel = Player:GetLevel();
    --if nLevel < 90 then        
	--	PushDebugMessage("#{JMQH_230829_8}")
	--	return
    --end
	--local ret=DataPool:Lua_IsMissionHaveDone(1554)
	--if ret==0 then
	--	PushDebugMessage("#{JMQH_230829_9}")
	--	return
	--end
	--if Pneuma:GetMF(g_JingMai_MF_OpenFenye2) ~= 1 then
	--	PushDebugMessage("#{JMQH_230829_10}")
	--	return
	--end
	--g_JingMai_FenYe = g_JingMai_Fenye_2
	--SelfJingMai_FenYe()
end
function SelfJingMai_FenYe3_function()
	--¼Ó¸öÅÐ¶Ï
	--local nLevel = Player:GetLevel();
    --if nLevel < 90 then        
	--	PushDebugMessage("#{JMQH_230829_8}")
	--	return
    --end
	--local ret=DataPool:Lua_IsMissionHaveDone(1554)
	--if ret==0 then
	--	PushDebugMessage("#{JMQH_230829_9}")
	--	return
	--end
	--if Pneuma:GetMF(g_JingMai_MF_OpenFenye3) ~= 1 then
	--	PushDebugMessage("#{JMQH_230829_10}")
	--	return
	--end
	--g_JingMai_FenYe = g_JingMai_Fenye_3
	--SelfJingMai_FenYe()
end
function SelfJingMai_Btn_Button()
	--SetJingMaiFenYeFlag(g_JingMai_FenYe)
end

function SelfJingMai_FenYeBtn_update()
	--¸ù¾Ýg_JingMai_FenYeÖØÖÃÏÂ¾­Âö·ÖÒ³°´Å¥µÄselect×´Ì¬
	--SelfJingMai_FenYe1:SetProperty("Selected", "False");
	--SelfJingMai_FenYe2:SetProperty("Selected", "False");
	--SelfJingMai_FenYe3:SetProperty("Selected", "False");
	--if g_JingMai_FenYe == g_JingMai_Fenye_1 then
	--	SelfJingMai_FenYe1:SetProperty("Selected", "True");
	--elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
	--	SelfJingMai_FenYe2:SetProperty("Selected", "True");
	--elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
	--	SelfJingMai_FenYe3:SetProperty("Selected", "True");
	--end
	--¸ù¾ÝMFÅÐ¶ÏÏÂ¾­Âö·ÖÒ³2ºÍ3ÊÇ·ñÒÑ¾­½âËøÁË
	--if Pneuma:GetMF(g_JingMai_MF_OpenFenye2) ~= 1 then
	--	SelfJingMai_FenYe2:Disable()
	--else
	--	SelfJingMai_FenYe2:Enable()
	--end
	--if Pneuma:GetMF(g_JingMai_MF_OpenFenye3) ~= 1 then
	--	SelfJingMai_FenYe3:Disable()
	--else
	--	SelfJingMai_FenYe3:Enable()
	--end
end

function SelfJingMai_fenye_update(sex)
	if SelfJingMai_IsOnlyFenYe1() == 1 then--2 3Ò³¶¼Ã»½âËø£¬Ò²¾ÍÊÇÖ»ÓÐµÚÒ»Ò³£¬ÕâÀï¿ØÖÆÖ»ÏÔÊ¾µÚÒ»Ò³µÄÄÚÈÝ
		g_JingMai_FenYe = g_JingMai_Fenye_1
	end
	SelfJingMai_FenYeBtn_update()
	SelfJingMai_Info1_Text:Hide()
	SelfJingMai_Info2_Text:Hide()
	SelfJingMai_Info3_Text:Hide()
	if g_JingMai_FenYe == g_JingMai_Fenye_1 then
		SelfJingMai_Info1_Text:Show()
	elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
		SelfJingMai_Info2_Text:Show()
	elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
		SelfJingMai_Info3_Text:Show()
	end
	--local myusetime = DataPool:lua_GetJingMaiFenYeTimeValue()
	--KillTimer("SelfJingMai_Watch_Time()")--¿ªÆôtimerÇ°ÏÈkillÒ»ÏÂ°É ÓÐ¸öµ¹¼ÆÊ±textºÍ¼¤»î°´Å¥ÌáÔç³öÏÖµÄÐ¡bug¿ÉÄÜÊÇÕâ¸öµãÒýÆðµÄ
	--SetTimer("SelfJingMai","SelfJingMai_Watch_Time()",myusetime*1000)
	--SelfJingMai_NV1_Btn:Enable()
	--SelfJingMai_NV1_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
	--SelfJingMai_NV2_Btn:Enable()
	--SelfJingMai_NV2_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
	--SelfJingMai_NV3_Btn:Enable()
	--SelfJingMai_NV3_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
	--SelfJingMai_NAN1_Btn:Enable()
	--SelfJingMai_NAN1_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
	--SelfJingMai_NAN2_Btn:Enable()
	--SelfJingMai_NAN2_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
	--SelfJingMai_NAN3_Btn:Enable()
	--SelfJingMai_NAN3_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö

	local fenyeflag = GetJingMaiFenYeFlag()
	--PushDebugMessage(g_JingMai_FenYe)
	if sex == 0 then
		if g_JingMai_FenYe == g_JingMai_Fenye_1 then
			SelfJingMai_NAN1_Head:Hide()
			SelfJingMai_NV1_Head:Show()
		elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
			SelfJingMai_NAN2_Head:Hide()
			SelfJingMai_NV2_Head:Show()
		elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
			SelfJingMai_NAN3_Head:Hide()
			SelfJingMai_NV3_Head:Show()
		end

		--if myusetime == 0 then
		--	if g_JingMai_FenYe == g_JingMai_Fenye_1 then
		--		SelfJingMai_NV1Watch_Time_Text:Hide()
		--		SelfJingMai_NV1Watch_DaoJiShi:Hide()
		--		SelfJingMai_NV1Watch_Bk2:Hide()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NV1_Btn:Show()
		--			SelfJingMai_NV1_Btn:Disable()
		--			SelfJingMai_NV1_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
		--		SelfJingMai_NV2Watch_Time_Text:Hide()
		--		SelfJingMai_NV2Watch_DaoJiShi:Hide()
		--		SelfJingMai_NV2Watch_Bk2:Hide()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NV2_Btn:Show()
		--			SelfJingMai_NV2_Btn:Disable()
		--			SelfJingMai_NV2_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
		--		SelfJingMai_NV3Watch_Time_Text:Hide()
		--		SelfJingMai_NV3Watch_DaoJiShi:Hide()
		--		SelfJingMai_NV3Watch_Bk2:Hide()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NV3_Btn:Show()
		--			SelfJingMai_NV3_Btn:Disable()
		--			SelfJingMai_NV3_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	end
		--
		--else
		--	if g_JingMai_FenYe == g_JingMai_Fenye_1 then
		--		SelfJingMai_NV1Watch_Time_Text:Show()
		--		SelfJingMai_NV1Watch_Time_Text:SetProperty("Timer", tostring( myusetime) )
		--		SelfJingMai_NV1Watch_DaoJiShi:Show()
		--		SelfJingMai_NV1Watch_Bk2:Show()
		--		--SelfJingMai_NV1_Btn:Hide()
		--		SelfJingMai_NV1_Btn:Show()
		--		SelfJingMai_NV1_Btn:Disable()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NV1_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
		--		SelfJingMai_NV2Watch_Time_Text:Show()
		--		SelfJingMai_NV2Watch_Time_Text:SetProperty("Timer", tostring( myusetime) )
		--		SelfJingMai_NV2Watch_DaoJiShi:Show()
		--		SelfJingMai_NV2Watch_Bk2:Show()
		--		--SelfJingMai_NV2_Btn:Hide()
		--		SelfJingMai_NV2_Btn:Show()
		--		SelfJingMai_NV2_Btn:Disable()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NV2_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
		--		SelfJingMai_NV3Watch_Time_Text:Show()
		--		SelfJingMai_NV3Watch_Time_Text:SetProperty("Timer", tostring( myusetime) )
		--		SelfJingMai_NV3Watch_DaoJiShi:Show()
		--		SelfJingMai_NV3Watch_Bk2:Show()
		--		--SelfJingMai_NV3_Btn:Hide()
		--		SelfJingMai_NV3_Btn:Show()
		--		SelfJingMai_NV3_Btn:Disable()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NV3_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	end
		--end
	else
		if g_JingMai_FenYe == g_JingMai_Fenye_1 then
			SelfJingMai_NAN1_Head:Show()
			SelfJingMai_NV1_Head:Hide()
		elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
			SelfJingMai_NAN2_Head:Show()
			SelfJingMai_NV2_Head:Hide()
		elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
			SelfJingMai_NAN3_Head:Show()
			SelfJingMai_NV3_Head:Hide()
		end
		--if myusetime == 0 then
		--	if g_JingMai_FenYe == g_JingMai_Fenye_1 then
		--		SelfJingMai_NAN1Watch_Time_Text:Hide()
		--		SelfJingMai_NAN1Watch_DaoJiShi:Hide()
		--		SelfJingMai_NAN1Watch_Bk2:Hide()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NAN1_Btn:Show()
		--			SelfJingMai_NAN1_Btn:Disable()
		--			SelfJingMai_NAN1_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
		--		SelfJingMai_NAN2Watch_Time_Text:Hide()
		--		SelfJingMai_NAN2Watch_DaoJiShi:Hide()
		--		SelfJingMai_NAN2Watch_Bk2:Hide()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NAN2_Btn:Show()
		--			SelfJingMai_NAN2_Btn:Disable()
		--			SelfJingMai_NAN2_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
		--		SelfJingMai_NAN3Watch_Time_Text:Hide()
		--		SelfJingMai_NAN3Watch_DaoJiShi:Hide()
		--		SelfJingMai_NAN3Watch_Bk2:Hide()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NAN3_Btn:Show()
		--			SelfJingMai_NAN3_Btn:Disable()
		--			SelfJingMai_NAN3_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	end
		--else
		--	if g_JingMai_FenYe == g_JingMai_Fenye_1 then
		--		SelfJingMai_NAN1Watch_Time_Text:Show()
		--		SelfJingMai_NAN1Watch_Time_Text:SetProperty("Timer", tostring( myusetime ) )
		--		SelfJingMai_NAN1Watch_DaoJiShi:Show()
		--		SelfJingMai_NAN1Watch_Bk2:Show()
		--		--SelfJingMai_NAN1_Btn:Hide()
		--		SelfJingMai_NAN1_Btn:Show()
		--		SelfJingMai_NAN1_Btn:Disable()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NAN1_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
		--		SelfJingMai_NAN2Watch_Time_Text:Show()
		--		SelfJingMai_NAN2Watch_Time_Text:SetProperty("Timer", tostring( myusetime ) )
		--		SelfJingMai_NAN2Watch_DaoJiShi:Show()
		--		SelfJingMai_NAN2Watch_Bk2:Show()
		--		--SelfJingMai_NAN2_Btn:Hide()
		--		SelfJingMai_NAN2_Btn:Show()
		--		SelfJingMai_NAN2_Btn:Disable()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NAN2_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
		--		SelfJingMai_NAN3Watch_Time_Text:Show()
		--		SelfJingMai_NAN3Watch_Time_Text:SetProperty("Timer", tostring( myusetime ) )
		--		SelfJingMai_NAN3Watch_DaoJiShi:Show()
		--		SelfJingMai_NAN3Watch_Bk2:Show()
		--		--SelfJingMai_NAN3_Btn:Hide()
		--		SelfJingMai_NAN3_Btn:Show()
		--		SelfJingMai_NAN3_Btn:Disable()
		--		if fenyeflag == g_JingMai_FenYe then
		--			SelfJingMai_NAN3_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
		--		end
		--	end
		--end
	end	
	if SelfJingMai_IsOnlyFenYe1() == 1 then--2 3Ò³¶¼Ã»½âËø£¬Ò²¾ÍÊÇÖ»ÓÐµÚÒ»Ò³ÕâÀïÔÚËùÓÐ¿Ø¼þÏÔÒþ´¦ÀíÍêÖ®ºóÔÙÅÐ¶ÏÊÇ·ñÖ»ÓÐµÚÒ»Ò³È»ºóÕë¶ÔµÚÒ»Ò³µÄ¿Ø¼þ½øÐÐÒþ²Ø¡£ÔÚ¿ªÍ·ÄÇ±ßÒÑ¾­¿ØÖÆÖ»ÏÔÊ¾µÚÒ»Ò³µÄ¿Ø¼þÁË¡£
		--SelfJingMai_NAN1_Btn:Hide()
		--SelfJingMai_NAN1Watch_Bk2:Hide()
		--SelfJingMai_NAN1Watch_DaoJiShi:Hide()
		--SelfJingMai_NAN1Watch_Time_Text:Hide()
		--
		--SelfJingMai_NV1_Btn:Hide()
		--SelfJingMai_NV1Watch_Bk2:Hide()
		--SelfJingMai_NV1Watch_DaoJiShi:Hide()
		--SelfJingMai_NV1Watch_Time_Text:Hide()
	end
end

function SelfJingMai_LoadControl()

	--´ò¿ª²¢Ôö¼Ótips
	if XUEWEI_LIST_NAN[0] == nil then
		XUEWEI_LIST_NAN[0] = SelfJingMai_NAN1_TianJing --Ìì¾®
		XUEWEI_LIST_NAN[1] = SelfJingMai_NAN1_YangChi --Ñô³Ø
		XUEWEI_LIST_NAN[2] = SelfJingMai_NAN1_XueHai --Ñªº£
		XUEWEI_LIST_NAN[3] = SelfJingMai_NAN1_QiMen --»þÃÅ
		XUEWEI_LIST_NAN[4] = SelfJingMai_NAN1_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
		XUEWEI_LIST_NAN[5] = SelfJingMai_NAN1_ShenTing --ÉñÍ¥
		XUEWEI_LIST_NAN[6] = SelfJingMai_NAN1_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)

		XUEWEI_LIST_NAN[0+7] = SelfJingMai_NAN2_TianJing --Ìì¾®
		XUEWEI_LIST_NAN[1+7] = SelfJingMai_NAN2_YangChi --Ñô³Ø
		XUEWEI_LIST_NAN[2+7] = SelfJingMai_NAN2_XueHai --Ñªº£
		XUEWEI_LIST_NAN[3+7] = SelfJingMai_NAN2_QiMen --»þÃÅ
		XUEWEI_LIST_NAN[4+7] = SelfJingMai_NAN2_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
		XUEWEI_LIST_NAN[5+7] = SelfJingMai_NAN2_ShenTing --ÉñÍ¥
		XUEWEI_LIST_NAN[6+7] = SelfJingMai_NAN2_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)

		XUEWEI_LIST_NAN[0+14] = SelfJingMai_NAN3_TianJing --Ìì¾®
		XUEWEI_LIST_NAN[1+14] = SelfJingMai_NAN3_YangChi --Ñô³Ø
		XUEWEI_LIST_NAN[2+14] = SelfJingMai_NAN3_XueHai --Ñªº£
		XUEWEI_LIST_NAN[3+14] = SelfJingMai_NAN3_QiMen --»þÃÅ
		XUEWEI_LIST_NAN[4+14] = SelfJingMai_NAN3_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
		XUEWEI_LIST_NAN[5+14] = SelfJingMai_NAN3_ShenTing --ÉñÍ¥
		XUEWEI_LIST_NAN[6+14] = SelfJingMai_NAN3_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)
		---------------------------------------------------------------

		XUEWEI_ANIMATE_NAN[0] = SelfJingMai_NAN1_TianJingAnimate
		XUEWEI_ANIMATE_NAN[1] = SelfJingMai_NAN1_YangChiAnimate
		XUEWEI_ANIMATE_NAN[2] = SelfJingMai_NAN1_XueHaiAnimate
		XUEWEI_ANIMATE_NAN[3] = SelfJingMai_NAN1_QiMenAnimate
		XUEWEI_ANIMATE_NAN[4] = SelfJingMai_NAN1_TanZhongAnimate
		XUEWEI_ANIMATE_NAN[5] = SelfJingMai_NAN1_ShenTingAnimate
		XUEWEI_ANIMATE_NAN[6] = SelfJingMai_NAN1_RenZhongAnimate

		XUEWEI_ANIMATE_NAN[0+7] = SelfJingMai_NAN2_TianJingAnimate
		XUEWEI_ANIMATE_NAN[1+7] = SelfJingMai_NAN2_YangChiAnimate
		XUEWEI_ANIMATE_NAN[2+7] = SelfJingMai_NAN2_XueHaiAnimate
		XUEWEI_ANIMATE_NAN[3+7] = SelfJingMai_NAN2_QiMenAnimate
		XUEWEI_ANIMATE_NAN[4+7] = SelfJingMai_NAN2_TanZhongAnimate
		XUEWEI_ANIMATE_NAN[5+7] = SelfJingMai_NAN2_ShenTingAnimate
		XUEWEI_ANIMATE_NAN[6+7] = SelfJingMai_NAN2_RenZhongAnimate

		XUEWEI_ANIMATE_NAN[0+14] = SelfJingMai_NAN3_TianJingAnimate
		XUEWEI_ANIMATE_NAN[1+14] = SelfJingMai_NAN3_YangChiAnimate
		XUEWEI_ANIMATE_NAN[2+14] = SelfJingMai_NAN3_XueHaiAnimate
		XUEWEI_ANIMATE_NAN[3+14] = SelfJingMai_NAN3_QiMenAnimate
		XUEWEI_ANIMATE_NAN[4+14] = SelfJingMai_NAN3_TanZhongAnimate
		XUEWEI_ANIMATE_NAN[5+14] = SelfJingMai_NAN3_ShenTingAnimate
		XUEWEI_ANIMATE_NAN[6+14] = SelfJingMai_NAN3_RenZhongAnimate

		XUEWEI_ANIMATE_NAN_ENHANSE[0] = SelfJingMai_NAN1_TianJingAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[1] = SelfJingMai_NAN1_YangChiAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[2] = SelfJingMai_NAN1_XueHaiAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[3] = SelfJingMai_NAN1_QiMenAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[4] = SelfJingMai_NAN1_TanZhongAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[5] = SelfJingMai_NAN1_ShenTingAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[6] = SelfJingMai_NAN1_RenZhongAnimate1

		XUEWEI_ANIMATE_NAN_ENHANSE[0+7] = SelfJingMai_NAN2_TianJingAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[1+7] = SelfJingMai_NAN2_YangChiAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[2+7] = SelfJingMai_NAN2_XueHaiAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[3+7] = SelfJingMai_NAN2_QiMenAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[4+7] = SelfJingMai_NAN2_TanZhongAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[5+7] = SelfJingMai_NAN2_ShenTingAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[6+7] = SelfJingMai_NAN2_RenZhongAnimate1

		XUEWEI_ANIMATE_NAN_ENHANSE[0+14] = SelfJingMai_NAN3_TianJingAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[1+14] = SelfJingMai_NAN3_YangChiAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[2+14] = SelfJingMai_NAN3_XueHaiAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[3+14] = SelfJingMai_NAN3_QiMenAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[4+14] = SelfJingMai_NAN3_TanZhongAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[5+14] = SelfJingMai_NAN3_ShenTingAnimate1
		XUEWEI_ANIMATE_NAN_ENHANSE[6+14] = SelfJingMai_NAN3_RenZhongAnimate1
	end
	if XUEWEI_LIST[0] == nil then
		XUEWEI_LIST[0] = SelfJingMai_NV1_TianJing --Ìì¾®
		XUEWEI_LIST[1] = SelfJingMai_NV1_YangChi --Ñô³Ø
		XUEWEI_LIST[2] = SelfJingMai_NV1_XueHai --Ñªº£
		XUEWEI_LIST[3] = SelfJingMai_NV1_QiMen --»þÃÅ
		XUEWEI_LIST[4] = SelfJingMai_NV1_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
		XUEWEI_LIST[5] = SelfJingMai_NV1_ShenTing --ÉñÍ¥
		XUEWEI_LIST[6] = SelfJingMai_NV1_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)

		XUEWEI_LIST[0+7] = SelfJingMai_NV2_TianJing --Ìì¾®
		XUEWEI_LIST[1+7] = SelfJingMai_NV2_YangChi --Ñô³Ø
		XUEWEI_LIST[2+7] = SelfJingMai_NV2_XueHai --Ñªº£
		XUEWEI_LIST[3+7] = SelfJingMai_NV2_QiMen --»þÃÅ
		XUEWEI_LIST[4+7] = SelfJingMai_NV2_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
		XUEWEI_LIST[5+7] = SelfJingMai_NV2_ShenTing --ÉñÍ¥
		XUEWEI_LIST[6+7] = SelfJingMai_NV2_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)

		XUEWEI_LIST[0+14] = SelfJingMai_NV3_TianJing --Ìì¾®
		XUEWEI_LIST[1+14] = SelfJingMai_NV3_YangChi --Ñô³Ø
		XUEWEI_LIST[2+14] = SelfJingMai_NV3_XueHai --Ñªº£
		XUEWEI_LIST[3+14] = SelfJingMai_NV3_QiMen --»þÃÅ
		XUEWEI_LIST[4+14] = SelfJingMai_NV3_TanZhong --Ì´ÖÐ(ÏÖÔÚÊÇÆøº£ÁË)
		XUEWEI_LIST[5+14] = SelfJingMai_NV3_ShenTing --ÉñÍ¥
		XUEWEI_LIST[6+14] = SelfJingMai_NV3_RenZhong --ÈËÖÐ(ÏÖÔÚÊÇÖÁÑôÁË)

		XUEWEI_ANIMATE[0] = SelfJingMai_NV1_TianJingAnimate
		XUEWEI_ANIMATE[1] = SelfJingMai_NV1_YangChiAnimate
		XUEWEI_ANIMATE[2] = SelfJingMai_NV1_XueHaiAnimate
		XUEWEI_ANIMATE[3] = SelfJingMai_NV1_QiMenAnimate
		XUEWEI_ANIMATE[4] = SelfJingMai_NV1_TanZhongAnimate
		XUEWEI_ANIMATE[5] = SelfJingMai_NV1_ShenTingAnimate
		XUEWEI_ANIMATE[6] = SelfJingMai_NV1_RenZhongAnimate

		XUEWEI_ANIMATE[0+7] = SelfJingMai_NV2_TianJingAnimate
		XUEWEI_ANIMATE[1+7] = SelfJingMai_NV2_YangChiAnimate
		XUEWEI_ANIMATE[2+7] = SelfJingMai_NV2_XueHaiAnimate
		XUEWEI_ANIMATE[3+7] = SelfJingMai_NV2_QiMenAnimate
		XUEWEI_ANIMATE[4+7] = SelfJingMai_NV2_TanZhongAnimate
		XUEWEI_ANIMATE[5+7] = SelfJingMai_NV2_ShenTingAnimate
		XUEWEI_ANIMATE[6+7] = SelfJingMai_NV2_RenZhongAnimate

		XUEWEI_ANIMATE[0+14] = SelfJingMai_NV3_TianJingAnimate
		XUEWEI_ANIMATE[1+14] = SelfJingMai_NV3_YangChiAnimate
		XUEWEI_ANIMATE[2+14] = SelfJingMai_NV3_XueHaiAnimate
		XUEWEI_ANIMATE[3+14] = SelfJingMai_NV3_QiMenAnimate
		XUEWEI_ANIMATE[4+14] = SelfJingMai_NV3_TanZhongAnimate
		XUEWEI_ANIMATE[5+14] = SelfJingMai_NV3_ShenTingAnimate
		XUEWEI_ANIMATE[6+14] = SelfJingMai_NV3_RenZhongAnimate

		XUEWEI_ANIMATE_ENHANSE[0] = SelfJingMai_NV1_TianJingAnimate1
		XUEWEI_ANIMATE_ENHANSE[1] = SelfJingMai_NV1_YangChiAnimate1
		XUEWEI_ANIMATE_ENHANSE[2] = SelfJingMai_NV1_XueHaiAnimate1
		XUEWEI_ANIMATE_ENHANSE[3] = SelfJingMai_NV1_QiMenAnimate1
		XUEWEI_ANIMATE_ENHANSE[4] = SelfJingMai_NV1_TanZhongAnimate1
		XUEWEI_ANIMATE_ENHANSE[5] = SelfJingMai_NV1_ShenTingAnimate1
		XUEWEI_ANIMATE_ENHANSE[6] = SelfJingMai_NV1_RenZhongAnimate1

		XUEWEI_ANIMATE_ENHANSE[0+7] = SelfJingMai_NV2_TianJingAnimate1
		XUEWEI_ANIMATE_ENHANSE[1+7] = SelfJingMai_NV2_YangChiAnimate1
		XUEWEI_ANIMATE_ENHANSE[2+7] = SelfJingMai_NV2_XueHaiAnimate1
		XUEWEI_ANIMATE_ENHANSE[3+7] = SelfJingMai_NV2_QiMenAnimate1
		XUEWEI_ANIMATE_ENHANSE[4+7] = SelfJingMai_NV2_TanZhongAnimate1
		XUEWEI_ANIMATE_ENHANSE[5+7] = SelfJingMai_NV2_ShenTingAnimate1
		XUEWEI_ANIMATE_ENHANSE[6+7] = SelfJingMai_NV2_RenZhongAnimate1

		XUEWEI_ANIMATE_ENHANSE[0+14] = SelfJingMai_NV3_TianJingAnimate1
		XUEWEI_ANIMATE_ENHANSE[1+14] = SelfJingMai_NV3_YangChiAnimate1
		XUEWEI_ANIMATE_ENHANSE[2+14] = SelfJingMai_NV3_XueHaiAnimate1
		XUEWEI_ANIMATE_ENHANSE[3+14] = SelfJingMai_NV3_QiMenAnimate1
		XUEWEI_ANIMATE_ENHANSE[4+14] = SelfJingMai_NV3_TanZhongAnimate1
		XUEWEI_ANIMATE_ENHANSE[5+14] = SelfJingMai_NV3_ShenTingAnimate1
		XUEWEI_ANIMATE_ENHANSE[6+14] = SelfJingMai_NV3_RenZhongAnimate1
	end
end

--function SelfJingMai_Watch_Time()
--	KillTimer("SelfJingMai_Watch_Time()")
--	SelfJingMai_NAN1Watch_Bk2:Hide()
--	SelfJingMai_NAN2Watch_Bk2:Hide()
--	SelfJingMai_NAN3Watch_Bk2:Hide()
--	SelfJingMai_NV1Watch_Bk2:Hide()
--	SelfJingMai_NV2Watch_Bk2:Hide()
--	SelfJingMai_NV3Watch_Bk2:Hide()
--
--	
--	if g_JingMai_FenYe == g_JingMai_Fenye_1 then
--		SelfJingMai_NAN1_Btn:Show() 
--		SelfJingMai_NV1_Btn:Show()  
--		SelfJingMai_NAN2_Btn:Hide() 
--		SelfJingMai_NV2_Btn:Hide() 
--		SelfJingMai_NAN3_Btn:Hide() 
--		SelfJingMai_NV3_Btn:Hide() 
--		if GetJingMaiFenYeFlag() == g_JingMai_FenYe then --¼¤»îÒ³ÃæA£¬²»×öÈÎºÎ²Ù×÷µÈÀäÈ´½áÊø£¬³öÏÖµÄ¼¤»î°´Å¥AÓ¦¸ÃÅÐ¶ÏÊÇ·ñÖÃ»Ò
--			SelfJingMai_NAN1_Btn:Disable() 
--			SelfJingMai_NV1_Btn:Disable()
--			SelfJingMai_NV1_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
--			SelfJingMai_NAN1_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
--		else
--			SelfJingMai_NAN1_Btn:Enable() 
--			SelfJingMai_NV1_Btn:Enable()
--			SelfJingMai_NV1_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
--			SelfJingMai_NAN1_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
--		end
--	elseif g_JingMai_FenYe == g_JingMai_Fenye_2 then
--		SelfJingMai_NAN1_Btn:Hide() 
--		SelfJingMai_NV1_Btn:Hide() 
--		SelfJingMai_NAN2_Btn:Show() 
--		SelfJingMai_NV2_Btn:Show() 
--		SelfJingMai_NAN3_Btn:Hide() 
--		SelfJingMai_NV3_Btn:Hide() 
--		if GetJingMaiFenYeFlag() == g_JingMai_FenYe then
--			SelfJingMai_NAN2_Btn:Disable() 
--			SelfJingMai_NV2_Btn:Disable() 
--			SelfJingMai_NV2_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
--			SelfJingMai_NAN2_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
--		else
--			SelfJingMai_NAN2_Btn:Enable() 
--			SelfJingMai_NV2_Btn:Enable()
--			SelfJingMai_NV2_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
--			SelfJingMai_NAN2_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
--		end
--	elseif g_JingMai_FenYe == g_JingMai_Fenye_3 then
--		SelfJingMai_NAN1_Btn:Hide() 
--		SelfJingMai_NV1_Btn:Hide() 
--		SelfJingMai_NAN2_Btn:Hide() 
--		SelfJingMai_NV2_Btn:Hide() 
--		SelfJingMai_NAN3_Btn:Show() 
--		SelfJingMai_NV3_Btn:Show() 
--		if GetJingMaiFenYeFlag() == g_JingMai_FenYe then
--			SelfJingMai_NAN3_Btn:Disable() 
--			SelfJingMai_NV3_Btn:Disable() 
--			SelfJingMai_NV3_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
--			SelfJingMai_NAN3_Btn:SetText("#{JMQH_230829_36}")--ÒÑÊ¹ÓÃ
--		else
--			SelfJingMai_NAN3_Btn:Enable() 
--			SelfJingMai_NV3_Btn:Enable()
--			SelfJingMai_NV3_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
--			SelfJingMai_NAN3_Btn:SetText("#{JMQH_230829_7}")--ÇÐ»»¾­Âö
--		end
--	end
--
--	SelfJingMai_NV1Watch_DaoJiShi:Hide()
--	SelfJingMai_NV2Watch_DaoJiShi:Hide()
--	SelfJingMai_NV3Watch_DaoJiShi:Hide()
--
--	SelfJingMai_NAN1Watch_DaoJiShi:Hide()
--	SelfJingMai_NAN2Watch_DaoJiShi:Hide()
--	SelfJingMai_NAN3Watch_DaoJiShi:Hide()
--
--	if SelfJingMai_IsOnlyFenYe1() == 1 then--2 3Ò³¶¼Ã»½âËø£¬Ò²¾ÍÊÇÖ»ÓÐµÚÒ»Ò³ÕâÀïÔÚËùÓÐ¿Ø¼þÏÔÒþ´¦ÀíÍêÖ®ºóÔÙÅÐ¶ÏÊÇ·ñÖ»ÓÐµÚÒ»Ò³È»ºóÕë¶ÔµÚÒ»Ò³µÄ¿Ø¼þ½øÐÐÒþ²Ø¡£
--		SelfJingMai_NAN1_Btn:Hide()
--		SelfJingMai_NAN1Watch_DaoJiShi:Hide()
--		SelfJingMai_NAN1Watch_Time_Text:Hide()
--
--		SelfJingMai_NV1_Btn:Hide()
--		SelfJingMai_NV1Watch_DaoJiShi:Hide()
--		SelfJingMai_NV1Watch_Time_Text:Hide()
--	end
--end

function SelfJingMai_IsOnlyFenYe1()--Ö»ÓÐ·ÖÒ³1Ê±·µ»Ø1£¬·ñÔò·µ»Ø0
	local is2Open = Pneuma:GetMF(g_JingMai_MF_OpenFenye2)
	local is3Open = Pneuma:GetMF(g_JingMai_MF_OpenFenye3)

	if is2Open == 0 and is3Open == 0 then
		return 1
	end
	return 0
end
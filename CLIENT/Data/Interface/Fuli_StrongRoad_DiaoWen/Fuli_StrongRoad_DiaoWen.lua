--siêu giá tr¸ t£ng lÕi  Song thuµc tính Ðiêu vån  dñ ð¥y Càn Khôn
--2019-11-14 15: 07: 16  Tiêu Dao TØ

---Ðiêu vån dùng toàn cøc lßþng biªn ð±i  begin
local Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS = {};
local Fuli_StrongRoad_DiaoWen_GetGift_DESCS = {};
local Fuli_StrongRoad_DiaoWen_GetGift_DESCS_EX ={}
local Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS_TIPS = {};
local Fuli_StrongRoad_DiaoWen_GetGift_Action = {};
local Fuli_StrongRoad_DiaoWen_03YeQian_Button = {};
local g_Levelnum = 4
local g_EquipCount = 8
local g_RebackText =
{
	[1] = "Mµt",
	[2] = "Hai",
	[3] = "Ba",
	[4] = "B¯n",
}
---Ðiêu vån dùng toàn cøc lßþng biªn ð±i  end

--dñ ð¥y Càn Khôn dùng toàn cøc lßþng biªn ð±i  begin
local g_ChengDan={0,0,0,0,0,0}
local Fuli_StrongRoad_Rebate_GetGolden_BUTTONS = {};
local Fuli_StrongRoad_Rebate_GetGolden_DESCS = {};
local Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX = {};
local Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS = {};
local Fuli_StrongRoad_Rebate_GetGolden_Action = {};
local Fuli_StrongRoad_Rebate_02YeQian_Button = {};
local GetGolden_BUTTONS = {};
local GetGolden_DESCS = {};
local GetGolden_DESCS_EX = {};
local GetGolden_BUTTONS_TIPS = {};
local GetGolden_Action = {};
local g_Rebate_Levelnum = 6
--dñ ð¥y Càn Khôn dùng toàn cøc lßþng biªn ð±i  end

--dùng cho bän ghi chép Tá Khai ngß¶i nào trang ký  1 là Song thuµc tính Ðiêu vån  2 là dñ ð¥y Càn Khôn
local g_OpenIndex = 1
local g_Fuli_StrongRoad_DiaoWen_Frame_UnifiedPosition;

local g_ButtonPos = {
											[1] = {x =0, y = 0, tipx =0, tipy =0},
											[2] = {x =0, y = 0, tipx =0, tipy =0},
											[3] = {x =0, y = 0, tipx =0, tipy =0},
											[4] = {x =0, y = 0, tipx =0, tipy =0},
											[5] = {x =0, y = 0, tipx =0, tipy =0},
											[6] = {x =0, y = 0, tipx =0, tipy =0},
										}
										
local CreateDate = 904691712			-- 2013?08?22?08:00:00

local nCharCreateDate = 0;
local g_bIsNewServerGiftsForLevelUpValid = 0

--===============================================
-- PreLoad()
--===============================================
function Fuli_StrongRoad_DiaoWen_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("UPDATE_StrongRoad_DIAOWEN")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)		--????
	this:RegisterEvent("ADJEST_UI_POS",false)				-- ???????????
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)	-- ??????????
	this:RegisterEvent("UPDATE_REDPOINT_IN_UI")
	this:RegisterEvent("OPEN_CHAOZHIFANKUI")
end

--===============================================
-- OnEvent()
--===============================================
function Fuli_StrongRoad_DiaoWen_OnEvent(event)
	--Fuli_StrongRoad_DiaoWen_Button5tips : Hide()
	if (event == "UI_COMMAND") and (tonumber(arg0) == 8909291) then
	--PushDebugMessage("diaowen")
		g_OpenIndex = 1
		Fuli_StrongRoad_DiaoWen_Open(2, 1)
	elseif (event == "UI_COMMAND") and (tonumber(arg0) == 8908922) then
		g_OpenIndex = 2
		Fuli_StrongRoad_Rebate_Open(1, 2)
	elseif (event == "UI_COMMAND") and (tonumber(arg0) == 20151204) then
		g_OpenIndex = 2
		Fuli_StrongRoad_Rebate_Open(2, 2)
	elseif (event == "UPDATE_StrongRoad_DIAOWEN") then
		if not this:IsVisible() then
			return
		end
		if g_OpenIndex == 1 then
			Fuli_StrongRoad_DiaoWen_Button02_Clicked()
		end
	elseif (event == "HIDE_ON_SCENE_TRANSED") then
		Fuli_StrongRoad_DiaoWen_Close()
	elseif (event == "ADJEST_UI_POS") then
		Fuli_StrongRoad_DiaoWen_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Fuli_StrongRoad_DiaoWen_On_ResetPos()
	elseif event == "UPDATE_REDPOINT_IN_UI" then
		if this:IsVisible() then
			Fuli_StrongRoad_DiaoWen_UpdateRedPointInUI()
		end
	elseif event == "OPEN_CHAOZHIFANKUI" then
		if(tonumber(arg0) == 0) then
			Fuli_StrongRoad_DiaoWen_On_ResetPos()
		else
			Fuli_StrongRoad_DiaoWen_On_SetLastPos()
		end
	--	this:Show()
--		Clear_XSCRIPT()
--		Set_XSCRIPT_Function_Name( "OnOpenChaoZhiFanKui" )
--		Set_XSCRIPT_ScriptID( 890928 )
--		Set_XSCRIPT_Parameter(0,0);
--		Set_XSCRIPT_ParamCount(1)
--		Send_XSCRIPT()
	--	Fuli_StrongRoad_DiaoWen_Open(2, 1)
	elseif ( event == "UI_COMMAND" and tonumber( arg0 ) == 8889072 ) then
		nCharCreateDate = Get_XParam_INT( 8 );
		g_bIsNewServerGiftsForLevelUpValid = Get_XParam_INT( 9 );
	end
end

--===============================================
-- OnLoad()
--===============================================
function Fuli_StrongRoad_DiaoWen_OnLoad()
	--dß¾i là Song thuµc tính Ðiêu vån Ðích
	Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS[1] = Fuli_StrongRoad_DiaoWen_Frame2_Button0
	Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS[2] = Fuli_StrongRoad_DiaoWen_Frame2_Button1
	Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS[3] = Fuli_StrongRoad_DiaoWen_Frame2_Button2
	Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS[4] = Fuli_StrongRoad_DiaoWen_Frame2_Button3

	Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS_TIPS[1] = Fuli_StrongRoad_DiaoWen_Frame2_Button0_tips
	Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS_TIPS[2] = Fuli_StrongRoad_DiaoWen_Frame2_Button1_tips
	Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS_TIPS[3] = Fuli_StrongRoad_DiaoWen_Frame2_Button2_tips
	Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS_TIPS[4] = Fuli_StrongRoad_DiaoWen_Frame2_Button3_tips

	Fuli_StrongRoad_DiaoWen_GetGift_DESCS[1] = Fuli_StrongRoad_DiaoWen_Frame2_Text0_1
	Fuli_StrongRoad_DiaoWen_GetGift_DESCS[2] = Fuli_StrongRoad_DiaoWen_Frame2_Text1_1
	Fuli_StrongRoad_DiaoWen_GetGift_DESCS[3] = Fuli_StrongRoad_DiaoWen_Frame2_Text2_1
	Fuli_StrongRoad_DiaoWen_GetGift_DESCS[4] = Fuli_StrongRoad_DiaoWen_Frame2_Text3_1

	Fuli_StrongRoad_DiaoWen_GetGift_DESCS_EX[1] = Fuli_StrongRoad_DiaoWen_Frame2_Text0_2
	Fuli_StrongRoad_DiaoWen_GetGift_DESCS_EX[2] = Fuli_StrongRoad_DiaoWen_Frame2_Text1_2
	Fuli_StrongRoad_DiaoWen_GetGift_DESCS_EX[3] = Fuli_StrongRoad_DiaoWen_Frame2_Text2_2
	Fuli_StrongRoad_DiaoWen_GetGift_DESCS_EX[4] = Fuli_StrongRoad_DiaoWen_Frame2_Text3_2

	Fuli_StrongRoad_DiaoWen_GetGift_Action[1] = Fuli_StrongRoad_DiaoWen_Frame2_Icon0
	Fuli_StrongRoad_DiaoWen_GetGift_Action[2] = Fuli_StrongRoad_DiaoWen_Frame2_Icon1
	Fuli_StrongRoad_DiaoWen_GetGift_Action[3] = Fuli_StrongRoad_DiaoWen_Frame2_Icon2
	Fuli_StrongRoad_DiaoWen_GetGift_Action[4] = Fuli_StrongRoad_DiaoWen_Frame2_Icon3

	Fuli_StrongRoad_DiaoWen_03YeQian_Button[1] = Fuli_StrongRoad_DiaoWen_Button01
	Fuli_StrongRoad_DiaoWen_03YeQian_Button[2] = Fuli_StrongRoad_DiaoWen_Button02

	--dß¾i là dñ ð¥y Càn Khôn Ðích
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[1] = Fuli_StrongRoad_Rebate_Frame2_Button1
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[2] = Fuli_StrongRoad_Rebate_Frame2_Button2
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[3] = Fuli_StrongRoad_Rebate_Frame2_Button3
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[4] = Fuli_StrongRoad_Rebate_Frame2_Button4
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[5] = Fuli_StrongRoad_Rebate_Frame2_Button5
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[6] = Fuli_StrongRoad_Rebate_Frame2_Button0

	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[1] = Fuli_StrongRoad_Rebate_Frame2_Button1_tips
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[2] = Fuli_StrongRoad_Rebate_Frame2_Button2_tips
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[3] = Fuli_StrongRoad_Rebate_Frame2_Button3_tips
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[4] = Fuli_StrongRoad_Rebate_Frame2_Button4_tips
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[5] = Fuli_StrongRoad_Rebate_Frame2_Button5_tips
	Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[6] = Fuli_StrongRoad_Rebate_Frame2_Button0_tips

	Fuli_StrongRoad_Rebate_GetGolden_DESCS[1] = Fuli_StrongRoad_Rebate_Frame2_Text1_1
	Fuli_StrongRoad_Rebate_GetGolden_DESCS[2] = Fuli_StrongRoad_Rebate_Frame2_Text2_1
	Fuli_StrongRoad_Rebate_GetGolden_DESCS[3] = Fuli_StrongRoad_Rebate_Frame2_Text3_1
	Fuli_StrongRoad_Rebate_GetGolden_DESCS[4] = Fuli_StrongRoad_Rebate_Frame2_Text4_1
	Fuli_StrongRoad_Rebate_GetGolden_DESCS[5] = Fuli_StrongRoad_Rebate_Frame2_Text5_1
	Fuli_StrongRoad_Rebate_GetGolden_DESCS[6] = Fuli_StrongRoad_Rebate_Frame2_Text0_1

	Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[1] = Fuli_StrongRoad_Rebate_Frame2_Text1_2
	Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[2] = Fuli_StrongRoad_Rebate_Frame2_Text2_2
	Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[3] = Fuli_StrongRoad_Rebate_Frame2_Text3_2
	Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[4] = Fuli_StrongRoad_Rebate_Frame2_Text4_2
	Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[5] = Fuli_StrongRoad_Rebate_Frame2_Text5_2
	Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[6] = Fuli_StrongRoad_Rebate_Frame2_Text0_2

	Fuli_StrongRoad_Rebate_GetGolden_Action[1] = Fuli_StrongRoad_Rebate_Frame2_Icon0
	Fuli_StrongRoad_Rebate_GetGolden_Action[2] = Fuli_StrongRoad_Rebate_Frame2_Icon1
	Fuli_StrongRoad_Rebate_GetGolden_Action[3] = Fuli_StrongRoad_Rebate_Frame2_Icon2
	Fuli_StrongRoad_Rebate_GetGolden_Action[4] = Fuli_StrongRoad_Rebate_Frame2_Icon3
	Fuli_StrongRoad_Rebate_GetGolden_Action[5] = Fuli_StrongRoad_Rebate_Frame2_Icon4
	Fuli_StrongRoad_Rebate_GetGolden_Action[6] = Fuli_StrongRoad_Rebate_Frame2_Icon5

	Fuli_StrongRoad_Rebate_02YeQian_Button[1] = Fuli_StrongRoad_Rebate_Button1
	Fuli_StrongRoad_Rebate_02YeQian_Button[2] = Fuli_StrongRoad_Rebate_Button2
	Fuli_StrongRoad_Rebate_02YeQian_Button[3] = Fuli_StrongRoad_Rebate_Button3

	GetGolden_BUTTONS[1] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button1
	GetGolden_BUTTONS[2] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button2
	GetGolden_BUTTONS[3] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button3
	GetGolden_BUTTONS[4] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button4
	GetGolden_BUTTONS[5] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button5
	GetGolden_BUTTONS[6] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button0

	GetGolden_BUTTONS_TIPS[1] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button1_tips
	GetGolden_BUTTONS_TIPS[2] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button2_tips
	GetGolden_BUTTONS_TIPS[3] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button3_tips
	GetGolden_BUTTONS_TIPS[4] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button4_tips
	GetGolden_BUTTONS_TIPS[5] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button5_tips
	GetGolden_BUTTONS_TIPS[6] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Button0_tips

	GetGolden_DESCS[1] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text1_1
	GetGolden_DESCS[2] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text2_1
	GetGolden_DESCS[3] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text3_1
	GetGolden_DESCS[4] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text4_1
	GetGolden_DESCS[5] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text5_1
	GetGolden_DESCS[6] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text0_1

	GetGolden_DESCS_EX[1] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text1_2
	GetGolden_DESCS_EX[2] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text2_2
	GetGolden_DESCS_EX[3] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text3_2
	GetGolden_DESCS_EX[4] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text4_2
	GetGolden_DESCS_EX[5] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text5_2
	GetGolden_DESCS_EX[6] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Text0_2

	GetGolden_Action[1] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Icon0
	GetGolden_Action[2] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Icon1
	GetGolden_Action[3] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Icon2
	GetGolden_Action[4] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Icon3
	GetGolden_Action[5] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Icon4
	GetGolden_Action[6] = Fuli_StrongRoad_Shenmu_Frame_KunWu_Frame2_Icon5

	g_Fuli_StrongRoad_DiaoWen_Frame_UnifiedPosition = Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition")
	g_ButtonPos[1].x	= Fuli_StrongRoad_DiaoWen_Button3:GetProperty("UnifiedXPosition");
	g_ButtonPos[1].y	= Fuli_StrongRoad_DiaoWen_Button3:GetProperty("UnifiedYPosition");
	g_ButtonPos[1].tipx	= Fuli_StrongRoad_DiaoWen_Button3tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[1].tipy	= Fuli_StrongRoad_DiaoWen_Button3tips:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[2].x	= Fuli_StrongRoad_DiaoWen_Button4:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[2].y	= Fuli_StrongRoad_DiaoWen_Button4:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[2].tipx	= Fuli_StrongRoad_DiaoWen_Button4tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[2].tipy	= Fuli_StrongRoad_DiaoWen_Button4tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[3].x	= Fuli_StrongRoad_DiaoWen_Button6:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[3].y	= Fuli_StrongRoad_DiaoWen_Button6:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[3].tipx	= Fuli_StrongRoad_DiaoWen_Button6tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[3].tipy	= Fuli_StrongRoad_DiaoWen_Button6tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[4].x	= Fuli_StrongRoad_DiaoWen_Button5:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[4].y	= Fuli_StrongRoad_DiaoWen_Button5:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[4].tipx	= Fuli_StrongRoad_DiaoWen_Button5tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[4].tipy	= Fuli_StrongRoad_DiaoWen_Button5tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[5].x	= Fuli_StrongRoad_DiaoWen_Button7:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[5].y	= Fuli_StrongRoad_DiaoWen_Button7:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[5].tipx	= Fuli_StrongRoad_DiaoWen_Button7tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[5].tipy	= Fuli_StrongRoad_DiaoWen_Button7tips:GetProperty("UnifiedYPosition");
	
	-- g_ButtonPos[6].x	= Fuli_StrongRoad_DiaoWen_Button8:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[6].y	= Fuli_StrongRoad_DiaoWen_Button8:GetProperty("UnifiedYPosition");
	-- g_ButtonPos[6].tipx	= Fuli_StrongRoad_DiaoWen_Button8tips:GetProperty("UnifiedXPosition");
	-- g_ButtonPos[6].tipy	= Fuli_StrongRoad_DiaoWen_Button8tips:GetProperty("UnifiedYPosition");
	
	g_ButtonPos[7].x	= Fuli_StrongRoad_DiaoWen_Button9:GetProperty("UnifiedXPosition");
	g_ButtonPos[7].y	= Fuli_StrongRoad_DiaoWen_Button9:GetProperty("UnifiedYPosition");
	g_ButtonPos[7].tipx	= Fuli_StrongRoad_DiaoWen_Button9tips:GetProperty("UnifiedXPosition");
	g_ButtonPos[7].tipy	= Fuli_StrongRoad_DiaoWen_Button9tips:GetProperty("UnifiedYPosition");
end

--===============================================
-- Close()
--===============================================
function Fuli_StrongRoad_DiaoWen_Close()
	this:Hide()
end

function Fuli_StrongRoad_DiaoWen_CloseClicked()
	Fuli_StrongRoad_DiaoWen_Close()
end


function Fuli_StrongRoad_DiaoWen_On_ResetPos()
	Fuli_StrongRoad_DiaoWen_Frame:SetProperty("UnifiedPosition", g_Fuli_StrongRoad_DiaoWen_Frame_UnifiedPosition)
end

function Fuli_StrongRoad_DiaoWen_On_SetLastPos()
	local SelfFuliUnionIPos = Variable:GetVariable("SelfFuliUIPos")
	if( SelfFuliUnionIPos ~= nil) then
		Fuli_StrongRoad_DiaoWen_Frame:SetProperty("UnifiedPosition", SelfFuliUnionIPos )
	end
end

--===============================================
-- lînh Ðiêu vån dung hþp phù
--===============================================
function Fuli_StrongRoad_DiaoWen_Frame2_GetGift(nlevel)
	if not this:IsVisible() then
		return
	end

	nlevel = nlevel - 1
	if nlevel < 4 or nlevel > 7 then
		return
	end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnChaoZhiFanKuiGetGift")
		Set_XSCRIPT_ScriptID( 890928 )
		Set_XSCRIPT_Parameter(0,nlevel)
		Set_XSCRIPT_Parameter(1,1)
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--===============================================
-- Tá Khai Song thuµc tính Ðiêu vån m£t biên
-- index1  tö vë trang ký 1 ngß¶i nào cái nút lña ch÷n trÕng thái
-- index3  tö vë trang ký 3 ngß¶i nào cái nút lña ch÷n trÕng thái
--===============================================
function Fuli_StrongRoad_DiaoWen_Open(index1, index3)
--PushDebugMessage("nCharCreateDate="..nCharCreateDate)
--PushDebugMessage("CreateDate="..CreateDate)

		local nJieRi = 2
		local nSalaryTask = 3
		local nShaoDang = 4
		local nOneDay = 5
		local nHuiGui 			= 6
		local nSuperSave		= 7
			-- vai di­n sáng tÕo ngày
		if ( nCharCreateDate < CreateDate ) or  ( g_bIsNewServerGiftsForLevelUpValid == 1 )  then
			Fuli_StrongRoad_DiaoWen_Button3 : Hide();
			nJieRi = nJieRi-1
			nSalaryTask = nSalaryTask - 1
			nShaoDang = nShaoDang-1
			nOneDay = nOneDay-1
			nHuiGui   = nHuiGui - 1
			nSuperSave = nSuperSave -1
		--	return
		else
			Fuli_StrongRoad_DiaoWen_Button3 : Hide();
		
		end
		
		-- local nLevel = Player:GetData("LEVEL");
		-- if ( nLevel < 35 ) then
			-- Fuli_StrongRoad_DiaoWen_Button6:Hide()
			-- nSalaryTask = -1
			-- nShaoDang = nShaoDang-1
			-- nOneDay = nOneDay-1			
			-- nHuiGui   = nHuiGui - 1
			-- nSuperSave = nSuperSave -1
		-- else
			-- Fuli_StrongRoad_DiaoWen_Button6:Show()
		-- end
		
		-- Fuli_StrongRoad_DiaoWen_Button5:Show()
		-- if ( nLevel < 60 ) then
			-- Fuli_StrongRoad_DiaoWen_Button5:Hide()
			-- nShaoDang = -1
			-- nOneDay = nOneDay-1			
			-- nHuiGui   = nHuiGui - 1
			-- nSuperSave = nSuperSave -1
		-- end

		-- tr· v« häo l­	
	   -- Fuli_StrongRoad_DiaoWen_Button8 : Show()
	    --elseif DataPool:Lua_GetUpdateTipsFlag( 2 ) == 0 then
--	    	Fuli_StrongRoad_DiaoWen_Button8 : Hide()
--	    	nHuiGui   = - 1
--	    	nSuperSave = nSuperSave -1
	    --end
	    -- m®t sung
	    --if DataPool:Lua_GetUpdateTipsFlag( 3 ) == 1 then
	    --	Fuli_StrongRoad_DiaoWen_Button9 : Show()
	    --elseif DataPool:Lua_GetUpdateTipsFlag( 3 ) == 0 then
	    	Fuli_StrongRoad_DiaoWen_Button9 : Hide()
	    	nSuperSave =-1; 
	    --end
		
		-- Fuli_StrongRoad_DiaoWen_Button4:SetProperty("UnifiedXPosition", g_ButtonPos[nJieRi].x);
		-- Fuli_StrongRoad_DiaoWen_Button4:SetProperty("UnifiedYPosition", g_ButtonPos[nJieRi].y);
		-- Fuli_StrongRoad_DiaoWen_Button4tips:SetProperty("UnifiedXPosition", g_ButtonPos[nJieRi].tipx);
		-- Fuli_StrongRoad_DiaoWen_Button4tips:SetProperty("UnifiedYPosition", g_ButtonPos[nJieRi].tipy);
	
	
		-- if nSalaryTask ~= -1 then
			-- Fuli_StrongRoad_DiaoWen_Button6:SetProperty("UnifiedXPosition", g_ButtonPos[nSalaryTask].x);
			-- Fuli_StrongRoad_DiaoWen_Button6:SetProperty("UnifiedYPosition", g_ButtonPos[nSalaryTask].y);
			-- Fuli_StrongRoad_DiaoWen_Button6tips:SetProperty("UnifiedXPosition", g_ButtonPos[nSalaryTask].tipx);
			-- Fuli_StrongRoad_DiaoWen_Button6tips:SetProperty("UnifiedYPosition", g_ButtonPos[nSalaryTask].tipy);
		-- end
		
		-- if nShaoDang ~= -1 then
			-- Fuli_StrongRoad_DiaoWen_Button5:SetProperty("UnifiedXPosition", g_ButtonPos[nShaoDang].x);
			-- Fuli_StrongRoad_DiaoWen_Button5:SetProperty("UnifiedYPosition", g_ButtonPos[nShaoDang].y);
			-- Fuli_StrongRoad_DiaoWen_Button5tips:SetProperty("UnifiedXPosition", g_ButtonPos[nShaoDang].tipx);
			-- Fuli_StrongRoad_DiaoWen_Button5tips:SetProperty("UnifiedYPosition", g_ButtonPos[nShaoDang].tipy);
		
		-- end
		
		-- if nOneDay ~= -1 then
			-- Fuli_StrongRoad_DiaoWen_Button7:SetProperty("UnifiedXPosition", g_ButtonPos[nOneDay].x);
			-- Fuli_StrongRoad_DiaoWen_Button7:SetProperty("UnifiedYPosition", g_ButtonPos[nOneDay].y);
			-- Fuli_StrongRoad_DiaoWen_Button7tips:SetProperty("UnifiedXPosition", g_ButtonPos[nOneDay].tipx);
			-- Fuli_StrongRoad_DiaoWen_Button7tips:SetProperty("UnifiedYPosition", g_ButtonPos[nOneDay].tipy);
			
		-- end		
		
		-- if nHuiGui ~= -1 then
			-- Fuli_StrongRoad_DiaoWen_Button8:SetProperty("UnifiedXPosition", g_ButtonPos[nHuiGui].x);
			-- Fuli_StrongRoad_DiaoWen_Button8:SetProperty("UnifiedYPosition", g_ButtonPos[nHuiGui].y);
			-- Fuli_StrongRoad_DiaoWen_Button8tips:SetProperty("UnifiedXPosition", g_ButtonPos[nHuiGui].tipx);
			-- Fuli_StrongRoad_DiaoWen_Button8tips:SetProperty("UnifiedYPosition", g_ButtonPos[nHuiGui].tipy);
		-- end
	
	
		if nSuperSave ~= -1 then
			Fuli_StrongRoad_DiaoWen_Button9:SetProperty("UnifiedXPosition", g_ButtonPos[nSuperSave].x);
			Fuli_StrongRoad_DiaoWen_Button9:SetProperty("UnifiedYPosition", g_ButtonPos[nSuperSave].y);
			Fuli_StrongRoad_DiaoWen_Button9tips:SetProperty("UnifiedXPosition", g_ButtonPos[nSuperSave].tipx);
			Fuli_StrongRoad_DiaoWen_Button9tips:SetProperty("UnifiedYPosition", g_ButtonPos[nSuperSave].tipy);
		end
		
		for i = 1, g_Levelnum do
			local getFlag = Get_XParam_INT(i-1) --0 1 2 3
			local eCount = Get_XParam_INT(i+3) -- 4 5 6 7
			if getFlag ~= 1 then
				if eCount < g_EquipCount then
					eCount = "#cff0000"..eCount
				end
				Fuli_StrongRoad_DiaoWen_GetGift_DESCS[i]:SetText(string.format("#G%s tr· v« quy #cfff263: S· m£c trang b¸ trung, ý #G%s#cfff263ki®n trang b¸ kh¡c #GÐiêu vån #cfff263c¤p b§c ðÕt t¾i #G%s#cfff263c¤p, khä l§p tÑc lînh #G2 cái Ðiêu vån dung hþp phù #cfff263(#Gbuµc ð¸nh #cfff263).", g_RebackText[i],g_EquipCount,i+3))
				Fuli_StrongRoad_DiaoWen_GetGift_DESCS_EX[i]:SetText(string.format("#cfff263trß¾c m£t ðã m£c thä phù hþp ði«u ki®n trang b¸ s¯ lßþng: #G%s/8#cfff263",eCount))
				--nêu lên
				Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS[i]:SetToolTip(string.format("#YÐi¬m ðánh khä lînh %s tr· v« quy!",g_RebackText[i]))
				--cái nút
				Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS[i]:Enable()
				Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS_TIPS[i]:Hide()
			else
				Fuli_StrongRoad_DiaoWen_GetGift_DESCS[i]:SetText(string.format("#G%s tr· v« quy #cfff263: Trß¾c m£t H°i quy ðã toàn bµ lînh, cµng nh§n ðßþc #G%s cái Ðiêu vån dung hþp phù #cfff263(#Gbuµc ð¸nh #cfff263).", g_RebackText[i],2))
				Fuli_StrongRoad_DiaoWen_GetGift_DESCS_EX[i]:SetText("")
				Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS[i]:Disable()
				Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS_TIPS[i]:SetToolTip(string.format("#YCác hÕ ðã lînh qua %s tr· v« quy!", g_RebackText[i]))
				Fuli_StrongRoad_DiaoWen_GetGift_BUTTONS_TIPS[i]:Show()
			end
--			PushDebugMessage("eCount "..eCount)
		end

		--DataPool:Lua_UpdateShuangXingDiaoWenItem()
		for i = 0, g_Levelnum-1 do --38001003
			local theAction = DataPool:CreateActionItemForShow(38001003,1)
			if theAction:GetID() ~= 0 then
				Fuli_StrongRoad_DiaoWen_GetGift_Action[i+1]:SetActionItem(theAction:GetID());
			end
		end

		--thiªt trí lña ch÷n trÕng thái
		Fuli_StrongRoad_DiaoWen_03YeQian_Button[1]:SetCheck(1)
		Fuli_StrongRoad_Rebate_02YeQian_Button[1]:SetCheck(0)
		Fuli_StrongRoad_Rebate_02YeQian_Button[2]:SetCheck(0)


	--	for i = 1, table.getn( Fuli_StrongRoad_DiaoWen_03YeQian_Button ) do
	--		if i == index3 then
	--			Fuli_StrongRoad_DiaoWen_03YeQian_Button[i]:SetCheck(1)
	--		else
	--			Fuli_StrongRoad_DiaoWen_03YeQian_Button[i]:SetCheck(0)
	--		end
	--	end
		Fuli_StrongRoad_Rebate_WenziquBK:Hide()
		Fuli_StrongRoad_Rebate_Wenziqu:SetText("#{JZJL_140816_27}")
		Fuli_StrongRoad_Rebate_WenziquBK:Show()

	--	Fuli_StrongRoad_Rebate_02YeQian:Hide()
		Fuli_StrongRoad_Shenmu_Frame:Hide()
		Fuli_StrongRoad_DiaoWen_Frame2:Show()
		Fuli_StrongRoad_DiaoWen_DiaoWen_Qianyuan:Show()

		--trß¾c ð£c tä hÕ phäi không  v« sau xóa
		Fuli_StrongRoad_Rebate_02YeQian_Button[1]:Show()
		Fuli_StrongRoad_Rebate_02YeQian_Button[2]:Show()
		Fuli_StrongRoad_Rebate_02YeQian_Button[3]:Hide()

		Fuli_StrongRoad_DiaoWen_UpdateRedPointInUI()

		Fuli_StrongRoad_DiaoWen_Button1:SetCheck(0)
		Fuli_StrongRoad_DiaoWen_Button2:SetCheck(1)
		Fuli_StrongRoad_DiaoWen_Button3:SetCheck(0)
		-- Fuli_StrongRoad_DiaoWen_Button4:SetCheck(0)
		-- Fuli_StrongRoad_DiaoWen_Button5:SetCheck(0)
		-- Fuli_StrongRoad_DiaoWen_Button6:SetCheck(0)

		this:Show()
end

function Fuli_StrongRoad_DiaoWen_01YeQianHK_Click()
Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenChaoZhiFanKui")
		Set_XSCRIPT_ScriptID(890928)
		Set_XSCRIPT_Parameter(0,890929)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function Fuli_StrongRoad_DiaoWen_01YeQianFB_Click()
	PushEvent( "OPEN_Fuli_StrongRoad_MONUMENT" )
	Fuli_StrongRoad_DiaoWen_Close()
end

--===============================================
-- lînh kim ðan
--===============================================
function Fuli_StrongRoad_Rebate_Frame2_GetGift(nIndex)
	if not this:IsVisible() then
      return
  end

  nIndex = nIndex + 4

  if nIndex < 4 or nIndex > 9 then
      return
  end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnChaoZhiFanKuiGetGift" )
		Set_XSCRIPT_ScriptID(890928)
		Set_XSCRIPT_Parameter(0,nIndex);
		Set_XSCRIPT_Parameter(1,2);
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--===============================================
-- lînh kim ðan
--===============================================
function Fuli_StrongRoad_Rebate_Frame2_GetGiftEx(nIndex)
	if not this:IsVisible() then
      return
  end

  nIndex = nIndex + 4

  if nIndex < 4 or nIndex > 9 then
      return
  end

	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnChaoZhiFanKuiGetGift" )
		Set_XSCRIPT_ScriptID(890928)
		Set_XSCRIPT_Parameter(0,nIndex);
		Set_XSCRIPT_Parameter(1,3);
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

--===============================================
-- Tá Khai dñ ð¥y Càn Khôn bµ ph§n
-- index2  tö vë trang ký 2 ngß¶i nào cái nút lña ch÷n trÕng thái
-- index3  tö vë trang ký 3 ngß¶i nào cái nút lña ch÷n trÕng thái
--===============================================
function Fuli_StrongRoad_Rebate_Open(index2, index3)

	-- vai di­n sáng tÕo ngày
	if ( nCharCreateDate < CreateDate )  or ( g_bIsNewServerGiftsForLevelUpValid == 1 ) then
		Fuli_StrongRoad_DiaoWen_Button3 : Hide();
	--	return
	else
		Fuli_StrongRoad_DiaoWen_Button3 : Show();
	end

	local ncurChengDan = Get_XParam_INT(0)
	local ncurLevel = Get_XParam_INT(1)
	local ncurPos = Get_XParam_INT(2)

	--PushDebugMessage("open")
	Fuli_StrongRoad_Shenmu_Frame:Show()
	Fuli_StrongRoad_DiaoWen_Frame2:Hide()
	Fuli_StrongRoad_DiaoWen_DiaoWen_Qianyuan:Hide()

	if index2 == 1 then
		for i = 1, g_Rebate_Levelnum do
		Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[i]:Enable();
		Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[i]:Hide()
	end

	if ncurLevel > 4 then
			--ð® 4 t¥ng ðã ði¬m toàn bµ
			Fuli_StrongRoad_Rebate_GetGolden_DESCS[6]:SetText("#cfff263Ki«n Nguyên Kim Ðan mµt l­ tr÷ng: Th¥n Mµc Vß½ng Ðïnh Ki«n nguyên ðan trong m¡t #GB¯n ph¦m ðan dßþc #cfff263toàn bµ #Gngßng ðan #cfff263hoàn thành sau, có th¬ #Gmi­n phí #cfff263lînh #G1#cfff263khöa #GKi«n Nguyên Kim Ðan #cfff263.")
			Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[6]:SetText(string.format("#cfff263b¯n ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/4",4))
			Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[6]:SetToolTip("#{YMQK_140612_5}")
	elseif ncurLevel < 4 then
			--ð® 4 t¥ng chßa m· ra
			Fuli_StrongRoad_Rebate_GetGolden_DESCS[6]:SetText("#{JZJL_140816_261}")
			Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[6]:SetText(string.format("#cfff263b¯n ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/4",0))
			Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[6]:SetToolTip("#{YMQK_140612_5}")
	else
			--ð® 4 t¥ng Vi trß¾c m£t t¥ng
		if ncurPos == ncurLevel then
				--ðã hoàn thành
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[6]:SetText("#{JZJL_140816_261}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[6]:SetText(string.format("#cfff263b¯n ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/4",4))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[6]:SetToolTip("#{YMQK_140612_5}")
		else
				--chßa xong thành
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[6]:SetText("#{JZJL_140816_261}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[6]:SetText(string.format("#cfff263b¯n ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/4",ncurPos))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[6]:SetToolTip("#{YMQK_140612_5}")
		end
	end

	if ncurLevel > 5 then
			--ð® 5 t¥ng ðã ði¬m toàn bµ
			Fuli_StrongRoad_Rebate_GetGolden_DESCS[1]:SetText("#{JZJL_140816_268}")
			Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[1]:SetText(string.format("#cfff263ngû ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/5",5))
			Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[1]:SetToolTip("#{YMQK_140612_5}")
	elseif ncurLevel < 5 then
			--ð® 5 t¥ng chßa m· ra
			Fuli_StrongRoad_Rebate_GetGolden_DESCS[1]:SetText("#{JZJL_140816_268}")
			Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[1]:SetText(string.format("#cfff263ngû ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/5",0))
			Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[1]:SetToolTip("#{YMQK_140612_5}")
			--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[1]:Disable()
	else
			--ð® 5 t¥ng Vi trß¾c m£t t¥ng
		if ncurPos == ncurLevel then
				--ðã hoàn thành
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[1]:SetText("#{JZJL_140816_268}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[1]:SetText(string.format("#cfff263ngû ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/5",5))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[1]:SetToolTip("#{YMQK_140612_5}")
		else
				--chßa xong thành
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[1]:SetText("#{JZJL_140816_268}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[1]:SetText(string.format("#cfff263ngû ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/5",ncurPos))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[1]:SetToolTip("#{YMQK_140612_5}")
				--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[1]:Disable()
		end
	end

	if ncurLevel > 6 then
			--ð® 6 t¥ng ðã ði¬m toàn bµ
			Fuli_StrongRoad_Rebate_GetGolden_DESCS[2]:SetText("#{JZJL_140816_271}")
			Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[2]:SetText(string.format("#cfff263sáu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/6",6))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[2]:SetToolTip("#{YMQK_140612_49}")
	elseif ncurLevel < 6 then
			--ð® 6 t¥ng chßa m· ra
			Fuli_StrongRoad_Rebate_GetGolden_DESCS[2]:SetText("#{JZJL_140816_271}")
			Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[2]:SetText(string.format("#cfff263sáu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/6",0))
			Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[2]:SetToolTip("#{YMQK_140612_49}")
			--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[2]:Disable()
	else
			--ð® 6 t¥ng Vi trß¾c m£t t¥ng
		if ncurPos == ncurLevel then
				--ðã hoàn thành
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[2]:SetText("#{JZJL_140816_271}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[2]:SetText(string.format("#cfff263sáu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/6",6))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[2]:SetToolTip("#{YMQK_140612_49}")
		else
				--chßa xong thành
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[2]:SetText("#{JZJL_140816_271}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[2]:SetText(string.format("#cfff263sáu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/6",ncurPos))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[2]:SetToolTip("#{YMQK_140612_49}")
				--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[2]:Disable()
		end
	end

	if ncurLevel > 7 then
			--ð® 7 t¥ng ðã ði¬m toàn bµ
			Fuli_StrongRoad_Rebate_GetGolden_DESCS[3]:SetText("#{JZJL_140816_275}")
			Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[3]:SetText(string.format("#cfff263bäy ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/7",7))
			Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[3]:SetToolTip("#{YMQK_140612_49}")
	elseif ncurLevel < 7 then
			--ð® 7 t¥ng chßa m· ra
			Fuli_StrongRoad_Rebate_GetGolden_DESCS[3]:SetText("#{JZJL_140816_275}")
			Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[3]:SetText(string.format("#cfff263bäy ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/7",0))
			Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[3]:SetToolTip("#{YMQK_140612_49}")
			--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[3]:Disable()
	else
			--ð® 7 t¥ng Vi trß¾c m£t t¥ng
		if ncurPos == ncurLevel then
				--ðã hoàn thành
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[3]:SetText("#{JZJL_140816_275}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[3]:SetText(string.format("#cfff263bäy ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/7",7))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[3]:SetToolTip("#{YMQK_140612_49}")
		else
				--chßa xong thành
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[3]:SetText("#{JZJL_140816_275}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[3]:SetText(string.format("#cfff263bäy ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/7",ncurPos))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[3]:SetToolTip("#{YMQK_140612_49}")
				--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[3]:Disable()
			end
		end

		if ncurLevel > 8 then
				--ð® 8 t¥ng ðã ði¬m toàn bµ
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[4]:SetText("#{JZJL_140816_278}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[4]:SetText(string.format("#cfff263Bát ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/8",8))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[4]:SetToolTip("#{YMQK_140612_49}")
		elseif ncurLevel < 8 then
				--ð® 8 t¥ng chßa m· ra
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[4]:SetText("#{JZJL_140816_278}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[4]:SetText(string.format("#cfff263Bát ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/8",0))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[4]:SetToolTip("#{YMQK_140612_49}")
				--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[4]:Disable()
		else
				--ð® 8 t¥ng Vi trß¾c m£t t¥ng
			if ncurPos == ncurLevel then
					--ðã hoàn thành
					Fuli_StrongRoad_Rebate_GetGolden_DESCS[4]:SetText("#{JZJL_140816_278}")
					Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[4]:SetText(string.format("#cfff263Bát ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/8",ncurPos))
					Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[4]:SetToolTip("#{YMQK_140612_49}")
			else
					--chßa xong thành
					Fuli_StrongRoad_Rebate_GetGolden_DESCS[4]:SetText("#{JZJL_140816_278}")
					Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[4]:SetText(string.format("#cfff263Bát ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/8",ncurPos))
					Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[4]:SetToolTip("#{YMQK_140612_49}")
					--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[4]:Disable()
			end
		end

		if ncurLevel > 9 then
				--ð® 9 t¥ng ðã ði¬m toàn bµ
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[5]:SetText("#{JZJL_140816_281}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[5]:SetText(string.format("#cfff263cØu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/9",9))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[5]:SetToolTip("#{YMQK_140612_49}")
		elseif ncurLevel < 9 then
				--ð® 9 t¥ng chßa m· ra
				Fuli_StrongRoad_Rebate_GetGolden_DESCS[5]:SetText("#{JZJL_140816_281}")
				Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[5]:SetText(string.format("#cfff263cØu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/9",0))
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[5]:SetToolTip("#{YMQK_140612_49}")
				--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[5]:Disable()
		else
				--ð® 9 t¥ng Vi trß¾c m£t t¥ng
			if ncurPos == ncurLevel then
					--ðã hoàn thành
					Fuli_StrongRoad_Rebate_GetGolden_DESCS[5]:SetText("#{JZJL_140816_281}")
					Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[5]:SetText(string.format("#cfff263cØu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/9",ncurPos))
					Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[5]:SetToolTip("#{YMQK_140612_49}")
			else
					--chßa xong thành
					Fuli_StrongRoad_Rebate_GetGolden_DESCS[5]:SetText("#{JZJL_140816_281}")
					Fuli_StrongRoad_Rebate_GetGolden_DESCS_EX[5]:SetText(string.format("#cfff263cØu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/9",ncurPos))
					--Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[5]:Disable()
					Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[5]:SetToolTip("#{YMQK_140612_49}")
			end
		end

		for i = 1, g_Rebate_Levelnum-1 do -- 4 5 6 7 8
			if Get_XParam_INT(i+3) == 1 then
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[i]:Disable()
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[i]:SetToolTip("#{YMQK_140612_6}")
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[i]:Show()
			end
		end
		if Get_XParam_INT(3) == 1 then -- 3
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS[6]:Disable()
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[6]:SetToolTip("#{YMQK_140612_6}")
				Fuli_StrongRoad_Rebate_GetGolden_BUTTONS_TIPS[6]:Show()
		end

		--DataPool:Lua_UpdateYuManQianKunBonusItem()
		for i = 0, g_Rebate_Levelnum-1 do
				local theAction = DataPool:CreateActionItemForShow(38000943,1)
				if theAction:GetID() ~= 0 then
					Fuli_StrongRoad_Rebate_GetGolden_Action[i+1]:SetActionItem(theAction:GetID());
				end
		end


		Fuli_StrongRoad_Rebate_WenziquBK:Hide()
		Fuli_StrongRoad_Rebate_Wenziqu:SetText("#{JZJL_140816_46}")
		Fuli_StrongRoad_Rebate_WenziquBK:Show()

	--	Fuli_StrongRoad_Rebate_02YeQian:Show()
		Fuli_StrongRoad_DiaoWen_YeQian:Show()
		Fuli_StrongRoad_Shenmu_Frame_QianYuan:Show()
		Fuli_StrongRoad_Shenmu_Frame_KunWu:Hide()
		Fuli_StrongRoad_Shenmu_Frame:Show()
		Fuli_StrongRoad_DiaoWen_Frame2:Hide()
	elseif index2 == 2 then
		for i = 1, g_Rebate_Levelnum do
			GetGolden_BUTTONS[i]:Enable();
			GetGolden_BUTTONS_TIPS[i]:Hide()
		end
        --////ncurPosdßþc tr¥n t¥ng
		--////ncurLeveltrß¾c m£t t¥ng c¤p b§c
		if ncurLevel > 4 then
				--ð® 4 t¥ng ðã ði¬m toàn bµ
				GetGolden_DESCS_EX[6]:SetText(string.format("#cfff263b¯n ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/4",4))
				GetGolden_DESCS[6]:SetText("#{JZJL_151203_2}")
				GetGolden_BUTTONS[6]:SetToolTip("#{YMQK_150914_11}")
		elseif ncurLevel < 4 then
				--ð® 4 t¥ng chßa m· ra
				GetGolden_DESCS[6]:SetText("#{JZJL_151203_2}")
				GetGolden_DESCS_EX[6]:SetText(string.format("#cfff263b¯n ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/4",0))
				GetGolden_BUTTONS[6]:SetToolTip("#{YMQK_150914_11}")
		else
				--ð® 4 t¥ng Vi trß¾c m£t t¥ng
			if ncurPos == ncurLevel then
					--ðã hoàn thành
					GetGolden_DESCS[6]:SetText("#{JZJL_151203_2}")
					GetGolden_DESCS_EX[6]:SetText(string.format("#cfff263b¯n ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/4",4))
					GetGolden_BUTTONS[6]:SetToolTip("#{YMQK_150914_11}")
			else
					--chßa xong thành
					GetGolden_DESCS[6]:SetText("#{JZJL_151203_2}")
					GetGolden_DESCS_EX[6]:SetText(string.format("#cfff263b¯n ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/4",ncurPos))
					GetGolden_BUTTONS[6]:SetToolTip("#{YMQK_150914_11}")
			end
		end

		if ncurLevel > 5 then
				--ð® 5 t¥ng ðã ði¬m toàn bµ
				GetGolden_DESCS_EX[1]:SetText(string.format("#cfff263ngû ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/5",5))
				GetGolden_DESCS[1]:SetText("#{JZJL_151203_7}")
				GetGolden_BUTTONS[1]:SetToolTip("#{YMQK_150914_11}")
		elseif ncurLevel < 5 then
				--ð® 5 t¥ng chßa m· ra
				GetGolden_DESCS[1]:SetText("#{JZJL_151203_7}")
				GetGolden_DESCS_EX[1]:SetText(string.format("#cfff263ngû ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/5",0))
				GetGolden_BUTTONS[1]:SetToolTip("#{YMQK_150914_11}")
				--GetGolden_BUTTONS[1]:Disable()
		else
				--ð® 5 t¥ng Vi trß¾c m£t t¥ng
			if ncurPos == ncurLevel then
					--ðã hoàn thành
					GetGolden_DESCS[1]:SetText("#{JZJL_151203_7}")
					GetGolden_DESCS_EX[1]:SetText(string.format("#cfff263ngû ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/5",5))
					GetGolden_BUTTONS[1]:SetToolTip("#{YMQK_150914_11}")
			else
					--chßa xong thành
					GetGolden_DESCS[1]:SetText("#{JZJL_151203_7}")
					GetGolden_DESCS_EX[1]:SetText(string.format("#cfff263ngû ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/5",ncurPos))
					GetGolden_BUTTONS[1]:SetToolTip("#{YMQK_150914_11}")
					--GetGolden_BUTTONS[1]:Disable()
			end
		end

		if ncurLevel > 6 then
				--ð® 6 t¥ng ðã ði¬m toàn bµ
				GetGolden_DESCS[2]:SetText("#{JZJL_151203_10}")
				GetGolden_DESCS_EX[2]:SetText(string.format("#cfff263sáu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/6",6))
					GetGolden_BUTTONS[2]:SetToolTip("#{YMQK_150914_28}")
		elseif ncurLevel < 6 then
				--ð® 6 t¥ng chßa m· ra
				GetGolden_DESCS[2]:SetText("#{JZJL_151203_10}")
				GetGolden_DESCS_EX[2]:SetText(string.format("#cfff263sáu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/6",0))
					GetGolden_BUTTONS[2]:SetToolTip("#{YMQK_150914_28}")
				--GetGolden_BUTTONS[2]:Disable()
		else
				--ð® 6 t¥ng Vi trß¾c m£t t¥ng
			if ncurPos == ncurLevel then
					--ðã hoàn thành
					GetGolden_DESCS[2]:SetText("#{JZJL_151203_10}")
					GetGolden_DESCS_EX[2]:SetText(string.format("#cfff263sáu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/6",6))
					GetGolden_BUTTONS[2]:SetToolTip("#{YMQK_150914_28}")
			else
					--chßa xong thành
					GetGolden_DESCS[2]:SetText("#{JZJL_151203_10}")
					GetGolden_DESCS_EX[2]:SetText(string.format("#cfff263sáu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/6",ncurPos))
					GetGolden_BUTTONS[2]:SetToolTip("#{YMQK_150914_28}")
					--GetGolden_BUTTONS[2]:Disable()
			end
		end

		if ncurLevel > 7 then
				--ð® 7 t¥ng ðã ði¬m toàn bµ
				GetGolden_DESCS[3]:SetText("#{JZJL_151203_14}")
				GetGolden_DESCS_EX[3]:SetText(string.format("#cfff263bäy ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/7",7))
				GetGolden_BUTTONS[3]:SetToolTip("#{YMQK_150914_28}")
		elseif ncurLevel < 7 then
				--ð® 7 t¥ng chßa m· ra
				GetGolden_DESCS[3]:SetText("#{JZJL_151203_14}")
				GetGolden_DESCS_EX[3]:SetText(string.format("#cfff263bäy ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/7",0))
				GetGolden_BUTTONS[3]:SetToolTip("#{YMQK_150914_28}")
				--GetGolden_BUTTONS[3]:Disable()
		else
				--ð® 7 t¥ng Vi trß¾c m£t t¥ng
			if ncurPos == ncurLevel then
					--ðã hoàn thành
					GetGolden_DESCS[3]:SetText("#{JZJL_151203_14}")
					GetGolden_DESCS_EX[3]:SetText(string.format("#cfff263bäy ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/7",7))
					GetGolden_BUTTONS[3]:SetToolTip("#{YMQK_150914_28}")
			else
					--chßa xong thành
					GetGolden_DESCS[3]:SetText("#{JZJL_151203_14}")
					GetGolden_DESCS_EX[3]:SetText(string.format("#cfff263bäy ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/7",ncurPos))
					GetGolden_BUTTONS[3]:SetToolTip("#{YMQK_150914_28}")
					--GetGolden_BUTTONS[3]:Disable()
			end
		end

		if ncurLevel > 8 then
				--ð® 8 t¥ng ðã ði¬m toàn bµ
				GetGolden_DESCS[4]:SetText("#{JZJL_151203_17}")
				GetGolden_DESCS_EX[4]:SetText(string.format("#cfff263Bát ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/8",8))
				GetGolden_BUTTONS[4]:SetToolTip("#{YMQK_150914_28}")
		elseif ncurLevel < 8 then
				--ð® 8 t¥ng chßa m· ra
				GetGolden_DESCS[4]:SetText("#{JZJL_151203_17}")
				GetGolden_DESCS_EX[4]:SetText(string.format("#cfff263Bát ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/8",0))
				GetGolden_BUTTONS[4]:SetToolTip("#{YMQK_150914_28}")
				--GetGolden_BUTTONS[4]:Disable()
		else
				--ð® 8 t¥ng Vi trß¾c m£t t¥ng
			if ncurPos == ncurLevel then
					--ðã hoàn thành
					GetGolden_DESCS[4]:SetText("#{JZJL_151203_17}")
					GetGolden_DESCS_EX[4]:SetText(string.format("#cfff263Bát ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/8",ncurPos))
					GetGolden_BUTTONS[4]:SetToolTip("#{YMQK_150914_28}")
			else
					--chßa xong thành
					GetGolden_DESCS[4]:SetText("#{JZJL_151203_17}")
					GetGolden_DESCS_EX[4]:SetText(string.format("#cfff263Bát ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/8",ncurPos))
					GetGolden_BUTTONS[4]:SetToolTip("#{YMQK_150914_28}")
					--GetGolden_BUTTONS[4]:Disable()
			end
		end

		if ncurLevel > 9 then
				--ð® 9 t¥ng ðã ði¬m toàn bµ
				GetGolden_DESCS[5]:SetText("#{JZJL_151203_20}")
				GetGolden_DESCS_EX[5]:SetText(string.format("#cfff263cØu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/9",9))
				GetGolden_BUTTONS[5]:SetToolTip("#{YMQK_150914_28}")
		elseif ncurLevel < 9 then
				--ð® 9 t¥ng chßa m· ra
				GetGolden_DESCS[5]:SetText("#{JZJL_151203_20}")
				GetGolden_DESCS_EX[5]:SetText(string.format("#cfff263cØu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/9",0))
				GetGolden_BUTTONS[5]:SetToolTip("#{YMQK_150914_28}")
				--GetGolden_BUTTONS[5]:Disable()
		else
				--ð® 9 t¥ng Vi trß¾c m£t t¥ng
			if ncurPos == ncurLevel then
					--ðã hoàn thành
					GetGolden_DESCS[5]:SetText("#{JZJL_151203_20}")
					GetGolden_DESCS_EX[5]:SetText(string.format("#cfff263cØu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #G%s/9",ncurPos))
					GetGolden_BUTTONS[5]:SetToolTip("#{YMQK_150914_28}")
			else
					--chßa xong thành
					GetGolden_DESCS[5]:SetText("#{JZJL_151203_20}")
					GetGolden_DESCS_EX[5]:SetText(string.format("#cfff263cØu ph¦m ðan dßþc ngßng ðan s¯ lßþng: #cff0000%s/9",ncurPos))
					--GetGolden_BUTTONS[5]:Disable()
					GetGolden_BUTTONS[5]:SetToolTip("#{YMQK_150914_28}")
			end
		end

		for i = 1, g_Rebate_Levelnum-1 do
			if Get_XParam_INT(i+3) == 1 then
				GetGolden_BUTTONS[i]:Disable()
				GetGolden_BUTTONS_TIPS[i]:SetToolTip("#{JZJL_151203_6}")
				GetGolden_BUTTONS_TIPS[i]:Show()
			end
		end
		if Get_XParam_INT(3) == 1 then
				GetGolden_BUTTONS[6]:Disable()
				GetGolden_BUTTONS_TIPS[6]:SetToolTip("#{JZJL_151203_6}")
				GetGolden_BUTTONS_TIPS[6]:Show()
		end

		--DataPool:Lua_UpdateYuManQianKunSecondBonusItem()
		for i = 0, g_Rebate_Levelnum-1 do
				local theAction = DataPool:CreateActionItemForShow(38000944,1)
				if theAction:GetID() ~= 0 then
					GetGolden_Action[i+1]:SetActionItem(theAction:GetID());
				end
		end

		Fuli_StrongRoad_Rebate_WenziquBK:Hide()
		Fuli_StrongRoad_Shenmu_Frame_KunWu_Wenziqu:SetText("#{JZJL_151203_1}")
		Fuli_StrongRoad_Shenmu_Frame_KunWu_Wenziqu:Show()
	--	Fuli_StrongRoad_Rebate_02YeQian:Show()
		Fuli_StrongRoad_DiaoWen_YeQian:Show()
		Fuli_StrongRoad_Shenmu_Frame_QianYuan:Hide()
		Fuli_StrongRoad_Shenmu_Frame_KunWu:Show()
		Fuli_StrongRoad_Shenmu_Frame:Show()
		Fuli_StrongRoad_DiaoWen_Frame2:Hide()
	end


		--trß¾c ð£c tä hÕ phäi không  v« sau xóa
		Fuli_StrongRoad_Rebate_02YeQian_Button[1]:Show()
		Fuli_StrongRoad_Rebate_02YeQian_Button[2]:Show()
		Fuli_StrongRoad_Rebate_02YeQian_Button[3]:Hide()

		--thiªt trí lña ch÷n trÕng thái
		for i = 1, table.getn( Fuli_StrongRoad_Rebate_02YeQian_Button ) do
			if i == index2 then
				Fuli_StrongRoad_Rebate_02YeQian_Button[i]:SetCheck(1)
			else
				Fuli_StrongRoad_Rebate_02YeQian_Button[i]:SetCheck(0)
			end
		end

	--	for i = 1, table.getn( Fuli_StrongRoad_DiaoWen_03YeQian_Button ) do
	--		if i == index3 then
	--			Fuli_StrongRoad_DiaoWen_03YeQian_Button[i]:SetCheck(1)
	--		else
	--			Fuli_StrongRoad_DiaoWen_03YeQian_Button[i]:SetCheck(0)
	--		end
	--	end

		Fuli_StrongRoad_DiaoWen_03YeQian_Button[1]:SetCheck(0)

		Fuli_StrongRoad_DiaoWen_UpdateRedPointInUI()

		Fuli_StrongRoad_DiaoWen_Button1:SetCheck(0)
		Fuli_StrongRoad_DiaoWen_Button2:SetCheck(1)
		Fuli_StrongRoad_DiaoWen_Button3:SetCheck(0)

		this:Show()
end

--===============================================
-- Tá Khai ðÑa con thiªt kª bµ ph§n
--===============================================
function Fuli_StrongRoad_InfantCard_Open()
	
	if 2 > 1 then
		PushDebugMessage("Fuli_StrongRoad_InfantCard_Open")
	    return
	end

	--nh§n ðßþc ca bài trang b¸ tình hu¯ng
	local CardLevel = {};
	CardLevel[1] = Get_XParam_INT(0)
	CardLevel[2] = Get_XParam_INT(1)
	CardLevel[3] = Get_XParam_INT(2)
	CardLevel[4] = Get_XParam_INT(3)
	CardLevel[5] = Get_XParam_INT(4)
	CardLevel[6] = Get_XParam_INT(5)

	--nh§n ðßþc lînh s¯ l¥n
	local nGetBonusTimes = {};
	nGetBonusTimes[1] = Get_XParam_INT(6)
	nGetBonusTimes[2] = Get_XParam_INT(7)
	nGetBonusTimes[3] = Get_XParam_INT(8)
	nGetBonusTimes[4] = Get_XParam_INT(9)
	nGetBonusTimes[5] = Get_XParam_INT(10)
	nGetBonusTimes[6] = Get_XParam_INT(11)

	--ActionItem
--	DataPool:Lua_ClearInfantCardLevelActionItem();
--	DataPool:Lua_SetInfantCardLevelActionItem( 0, 38001310, 1 );
--	DataPool:Lua_SetInfantCardLevelActionItem( 1, 38001310, 1 );
--	DataPool:Lua_SetInfantCardLevelActionItem( 2, 38001310, 1 );
--	DataPool:Lua_SetInfantCardLevelActionItem( 3, 38001310, 1 );
--	DataPool:Lua_SetInfantCardLevelActionItem( 4, 38001310, 1 );
--	DataPool:Lua_SetInfantCardLevelActionItem( 5, 38001310, 1 );
--	DataPool:Lua_UpdateInfantCardLevelActionItem();

	for i = 1, g_InfantCard_Count do
		--bi¬u hi®n ActionItem
		local theAction = EnumAction(i-1, "infantcardlevel_item");
		if theAction:GetID() ~= 0 then
			Fuli_StrongRoad_InfantCard_Action[i]:SetActionItem(theAction:GetID());
		end

		local nTimes = nGetBonusTimes[i];
		--bi¬u hi®n vån tñ miêu tä
		if nTimes == nil or nTimes >= 8 then	--????8?
			Fuli_StrongRoad_InfantCard_Desc[i]:SetText("#{CZZN_150717_12}");
		else

			local strDesc = string.format("#{CZZN_150717_03}", Fuli_StrongRoad_InfantCard_Name[i],
					Fuli_StrongRoad_InfantCard_BonusConfig[nTimes].Level, Fuli_StrongRoad_InfantCard_BonusConfig[nTimes].Bonus );
			local strDesc2 = string.format("#{CZZN_150717_10}", Fuli_StrongRoad_InfantCard_Name[i],
					CardLevel[i], Fuli_StrongRoad_InfantCard_BonusConfig[nTimes].Level );

			if CardLevel[i] >= Fuli_StrongRoad_InfantCard_BonusConfig[nTimes].Level then
				strDesc2 = "#G"..strDesc2;
			else
				strDesc2 = "#cff0000"..strDesc2;
			end

			Fuli_StrongRoad_InfantCard_Desc[i]:SetText( strDesc.."#r"..strDesc2 );
		end

		--bi¬u hi®n cái nút trÕng thái
		if nTimes == nil or nTimes >= 8 then	--????8?
			Fuli_StrongRoad_InfantCard_Buttons[i]:Disable();
			--Fuli_StrongRoad_InfantCard_ButtonTips[i]:SetToolTip("#{CZZN_150717_14}");
		else
			Fuli_StrongRoad_InfantCard_Buttons[i]:Enable();
			local nBonus = 0;
			for lvl=nTimes, 7 do
				if CardLevel[i] >= Fuli_StrongRoad_InfantCard_BonusConfig[lvl].Level then
					nBonus = nBonus + Fuli_StrongRoad_InfantCard_BonusConfig[lvl].Bonus
				end
			end
			if nBonus > 0 then
				local strTip = string.format("#{CZZN_150717_13}", nBonus);
				Fuli_StrongRoad_InfantCard_Buttons[i]:SetToolTip( strTip );
			else
				Fuli_StrongRoad_InfantCard_Buttons[i]:SetToolTip( "" );
			end
		end

	end

	if SystemSetup : IsClassic() == 1 then
		Fuli_StrongRoad_Rebate_Wenziqu:Hide()
		Fuli_StrongRoad_Rebate_Wenziqu:Hide();
		Fuli_StrongRoad_Infant_Explain:SetText("#{CZZN_150717_02}")
		Fuli_StrongRoad_Infant_Explain:Show()
	else
		Fuli_StrongRoad_Rebate_WenziquBK:Hide()
		Fuli_StrongRoad_Rebate_Wenziqu:Hide();
		Fuli_StrongRoad_Infant_Explain:SetText("#{CZZN_150717_02}")
		Fuli_StrongRoad_Infant_Explain:Show()
	end
--	Fuli_StrongRoad_Rebate_02YeQian:Hide()
	Fuli_StrongRoad_Rebate_Frame2:Hide()
	Fuli_StrongRoad_DiaoWen_Frame2:Hide()
	Fuli_StrongRoad_Infant_Frame:Show();

	Fuli_StrongRoad_DiaoWen_Button01:SetCheck(0)
--	Fuli_StrongRoad_DiaoWen_Button02:SetCheck(0)
	Fuli_StrongRoad_DiaoWen_Button03:SetCheck(1)

	Fuli_StrongRoad_DiaoWen_UpdateRedPointInUI()

	Fuli_StrongRoad_DiaoWen_Button1:SetCheck(0)
	Fuli_StrongRoad_DiaoWen_Button2:SetCheck(1)
	Fuli_StrongRoad_DiaoWen_Button3:SetCheck(0)

	this:Show()
end
--===============================================
-- hß¾ng phøc vø khí thïnh c¥u Tá Khai dñ ð¥y Càn Khôn
--===============================================
function Fuli_StrongRoad_DiaoWen_Button01_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenChaoZhiFanKui")
		Set_XSCRIPT_ScriptID(890928)
		Set_XSCRIPT_Parameter(0,1)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--===============================================
-- hß¾ng phøc vø khí thïnh c¥u Tá Khai Song thuµc tính Ðiêu vån
--===============================================
function Fuli_StrongRoad_DiaoWen_Button02_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenChaoZhiFanKui")
		Set_XSCRIPT_ScriptID(890928)
		Set_XSCRIPT_Parameter(0,2)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

--===============================================
-- hß¾ng phøc vø khí thïnh c¥u Tá Khai dñ ð¥y Càn Khôn ð® nh¸ trang
--===============================================
function Fuli_StrongRoad_DiaoWen_Button03_Clicked()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("OnOpenChaoZhiFanKui")
		Set_XSCRIPT_ScriptID(890928)
		Set_XSCRIPT_Parameter(0,3)
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT()
end

function Fuli_StrongRoad_DiaoWen_UpdateRedPointInUI()

--	Fuli_StrongRoad_DiaoWen_Button01tips:Hide()
--	Fuli_StrongRoad_DiaoWen_Button02tips:Hide()
--	Fuli_StrongRoad_Rebate_Button1tips:Hide()
--	Fuli_StrongRoad_Rebate_Button2tips:Hide()
--	Fuli_StrongRoad_Rebate_Button3tips:Hide()

	Fuli_StrongRoad_DiaoWen_Button1tips:Hide()
	Fuli_StrongRoad_DiaoWen_Button2tips:Hide()
	Fuli_StrongRoad_DiaoWen_Button3tips:Hide()
	Fuli_StrongRoad_DiaoWen_Button01tips:Hide()
	Fuli_StrongRoad_Rebate_Button1tips:Hide()
	Fuli_StrongRoad_Rebate_Button2tips:Hide()
	Fuli_StrongRoad_Rebate_Button3tips:Hide()

	-- ð±i m¾i ti¬u ði¬m ðö
	-- if Lua_CheckFuliRedPoint(7) == 1 then
		-- Fuli_StrongRoad_DiaoWen_Button7tips : Show()
	-- else
		-- Fuli_StrongRoad_DiaoWen_Button7tips : Hide()
	-- end

	-- tr· v« häo l­
	-- if Lua_CheckFuliRedPoint(8) == 1 then
		-- Fuli_StrongRoad_DiaoWen_Button8tips : Show()
	-- else
		-- Fuli_StrongRoad_DiaoWen_Button8tips : Hide()
	-- end

	if Lua_CheckFuliRedPoint(1) == 1 then
		Fuli_StrongRoad_DiaoWen_Button1tips : Show()
	else
		Fuli_StrongRoad_DiaoWen_Button1tips : Hide()
	end

	if Lua_CheckFuliRedPoint(2) == 1 then
		Fuli_StrongRoad_DiaoWen_Button2tips : Show()
	else
		Fuli_StrongRoad_DiaoWen_Button2tips : Hide()
	end

	if Lua_CheckFuliRedPoint(3) == 0 then
		Fuli_StrongRoad_DiaoWen_Button3tips : Hide()
	else
		Fuli_StrongRoad_DiaoWen_Button3tips : Show()
	end

	-- if Lua_CheckFuliRedPoint(4) == 1 then
		-- Fuli_StrongRoad_DiaoWen_Button4tips : Show()
	-- else
		-- Fuli_StrongRoad_DiaoWen_Button4tips : Hide()
	-- end
	
	-- Fuli_StrongRoad_DiaoWen_Button6tips : Hide()
	
	if Lua_CheckFuliRedPoint(1) == 1 then
		Fuli_StrongRoad_DiaoWen_Button01tips:Show()
	end

	if Lua_CheckFuliRedPoint(2) == 1 then
		Fuli_StrongRoad_DiaoWen_Button02tips:Show()
	end
	
	-- if Lua_CheckFuliRedPoint(5) == 1 then
		-- Fuli_StrongRoad_DiaoWen_Button5tips : Show()
	-- else
		-- Fuli_StrongRoad_DiaoWen_Button5tips : Hide()
	-- end	
	
	-- phúc lþi  m®t sung  
	if Lua_CheckFuliRedPoint(9) == 1 then
		Fuli_StrongRoad_DiaoWen_Button9tips : Show()
	else
		Fuli_StrongRoad_DiaoWen_Button9tips : Hide()
	end
	
end


function Fuli_StrongRoad_DiaoWen_Button1_Click()
		Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("Opqiandao")
		Set_XSCRIPT_ScriptID(891106)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	Variable:SetVariable("SelfFuliUIPos", Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_StrongRoad_DiaoWen_Button2_Click()
local nLevel = Player:GetData("LEVEL")
	if ( nLevel < 15 ) then
		PushDebugMessage("#{FLRK_160608_10}")
		return
	end
    Lua_OpenFuliPage(2)
end

function Fuli_StrongRoad_DiaoWen_Button3_Click()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "ToUi" )
		Set_XSCRIPT_ScriptID( 890890)
		Set_XSCRIPT_ParamCount( 0 )
	Send_XSCRIPT()
	this:Hide();
	Variable:SetVariable("SelfFuliUIPos", Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition"), 1)
	
end

-- function Fuli_StrongRoad_DiaoWen_Button4_Click()
	
	-- Lua_OpenFuliPage(4)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition"), 1)
-- --	this:Hide()
-- end

-- function Fuli_StrongRoad_DiaoWen_Button5_Click()
	-- local nLevel = Player:GetData("LEVEL");
	-- if ( nLevel < 60 ) then
		-- PushDebugMessage("#{JFRW_170217_4}")
		-- return
	-- end
	
	-- Lua_OpenFuliPage(5)
	
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition"), 1)
-- end

-- function Fuli_StrongRoad_DiaoWen_Button6_Click()
	-- local nLevel = Player:GetData("LEVEL");
	-- if ( nLevel < 35 ) then
		-- return
	-- end
	-- Lua_OpenFuliPage(6)

	-- Variable:SetVariable("SelfFuliUIPos", Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition"), 1)
-- end

-- function Fuli_StrongRoad_DiaoWen_Button7_Click()
	-- local nLevel = Player:GetData("LEVEL");
	-- if ( nLevel < 15 ) then
		-- PushDebugMessage("#{MRLB_170623_03}")
		-- return
	-- end
	-- Lua_OpenFuliPage(7)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition"), 1)
-- end

-- function Fuli_StrongRoad_DiaoWen_Button8_Click()
	-- Lua_OpenFuliPage(8)
	-- Variable:SetVariable("SelfFuliUIPos", Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition"), 1)
-- end

function Fuli_StrongRoad_DiaoWen_Button9_Click()
	Lua_OpenFuliPage(9)
	Variable:SetVariable("SelfFuliUIPos", Fuli_StrongRoad_DiaoWen_Frame:GetProperty("UnifiedPosition"), 1)
end

function Fuli_StrongRoad_DiaoWen_Refresh_ButtonTips()
	-- ð±i m¾i ti¬u ði¬m ðö
	-- if Lua_CheckFuliRedPoint(7) == 1 then
		-- Fuli_StrongRoad_DiaoWen_Button7tips : Show()
	-- else
		-- Fuli_StrongRoad_DiaoWen_Button7tips : Hide()
	-- end

	-- tr· v« häo l­
	-- if Lua_CheckFuliRedPoint(8) == 1 then
		-- Fuli_StrongRoad_DiaoWen_Button8tips : Show()
	-- else
		-- Fuli_StrongRoad_DiaoWen_Button8tips : Hide()
	-- end

	if Lua_CheckFuliRedPoint(1) == 1 then
		Fuli_StrongRoad_DiaoWen_Button1tips : Show()
	else
		Fuli_StrongRoad_DiaoWen_Button1tips : Hide()
	end

	if Lua_CheckFuliRedPoint(2) == 1 then
		Fuli_StrongRoad_DiaoWen_Button2tips : Show()
	else
		Fuli_StrongRoad_DiaoWen_Button2tips : Hide()
	end

	if Lua_CheckFuliRedPoint(3) == 0 then
		Fuli_StrongRoad_DiaoWen_Button3tips : Hide()
	else
		Fuli_StrongRoad_DiaoWen_Button3tips : Show()
	end

	-- if Lua_CheckFuliRedPoint(4) == 1 then
		-- Fuli_StrongRoad_DiaoWen_Button4tips : Show()
	-- else
		-- Fuli_StrongRoad_DiaoWen_Button4tips : Hide()
	-- end
	
	-- Fuli_StrongRoad_DiaoWen_Button6tips : Hide()
	
	if Lua_CheckFuliRedPoint(1) == 1 then
		Fuli_StrongRoad_DiaoWen_Button01tips:Show()
	end

	if Lua_CheckFuliRedPoint(2) == 1 then
		Fuli_StrongRoad_DiaoWen_Button02tips:Show()
	end
	
	-- if Lua_CheckFuliRedPoint(5) == 1 then
		-- Fuli_StrongRoad_DiaoWen_Button5tips : Show()
	-- else
		-- Fuli_StrongRoad_DiaoWen_Button5tips : Hide()
	-- end	
	
	-- phúc lþi  m®t sung  
	if Lua_CheckFuliRedPoint(9) == 1 then
		Fuli_StrongRoad_DiaoWen_Button9tips : Show()
	else
		Fuli_StrongRoad_DiaoWen_Button9tips : Hide()
	end
end
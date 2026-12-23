-- XiaRi_YanMenShow tinh höa sinh nhÕn môn tri¬n lãm bÑc hoÕ cuµn tròn m£t biên  2022-5-9 lishilong
-- !!!reloadscript =XiaRi_YanMenShow
--

local g_XiaRi_YanMenShow_Frame_UnifiedPosition
local MAX_OBJ_DISTANCE 		= 3.0
local g_nObjCaredIDClient 	= -1
local g_nServerObjID 		= -1
local bCaredItem 			= 0
local bCaredObj 			= 1
local bCaredMoney 			= 0
local bCaredYuanBao			= 0
local g_nComfirmParam1		= 0

local g_nUICommandID		= 79102002
local g_nImagePosX			= 0 
local g_nImagePosY			= 0 

local g_XiaRi_YanMenShow_ShowTime = 5

--=========================================================
-- PreLoad
--=========================================================
function XiaRi_YanMenShow_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OBJECT_CARED_EVENT")
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	if 1 == bCaredItem then
		this:RegisterEvent("PACKAGE_ITEM_CHANGED")
	end
	if 1 == bCaredMoney then
		this:RegisterEvent("UNIT_MONEY")
		this:RegisterEvent("MONEYJZ_CHANGE")
	end
	if 1 == bCaredYuanBao then
		this:RegisterEvent("UPDATE_YUANBAO")
	end
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

--=========================================================
-- OnLoad
--=========================================================
function XiaRi_YanMenShow_OnLoad()
	g_XiaRi_YanMenShow_Frame_UnifiedPosition = XiaRi_YanMenShow_Frame:GetProperty("UnifiedPosition")
	
	-- g_nImagePosX = XiaRi_YanMenShow_Image1 : GetProperty("UnifiedXPosition")
	-- g_nImagePosY = XiaRi_YanMenShow_Image1 : GetProperty("UnifiedYPosition")

	-- XiaRi_YanMenShow_OK_Button : SetEvent("Clicked", "XiaRi_YanMenShow_ConfirmClick()")
end

--=========================================================
-- OnEvent
--=========================================================
function XiaRi_YanMenShow_OnEvent(event)
	if ( event == "UI_COMMAND" and tonumber(arg0) == g_nUICommandID ) then
		-- 0  ðóng cØa, 1  Tá Khai, 2  näy sinh cái m¾i, 3  l¥n thÑ hai xác nh§n khuông
		local nOpType 	= Get_XParam_INT(0)

		-- ðóng cØa m£t biên
		if 0 == nOpType then	
			if this:IsVisible() then
				XiaRi_YanMenShow_OnClose()
			end
		end

		-- Tá Khai m£t biên
		if 1 == nOpType then
			-- chú ý npc
			if 1 == bCaredObj then
				local nServerObjID 	= Get_XParam_INT(1)
				if nServerObjID == nil or nServerObjID < 0 then
					if this:IsVisible() then
						XiaRi_YanMenShow_OnClose()
					end
				end
				g_nServerObjID = nServerObjID
				g_nObjCaredIDClient = DataPool : GetNPCIDByServerID(tonumber(nServerObjID))
				BeginCareObject_XiaRi_YanMenShow()
			end

			-- bi¬u hi®n m£t biên
			-- vì giäi quyªt m£t biên b¸ che v¤n ð«, trß¾c ðem m£t biên ðóng
			if this:IsVisible() then
				XiaRi_YanMenShow_OnClose()
			end
			XiaRi_YanMenShow_Reset()
			XiaRi_YanMenShow_Frame_On_ResetPos()
			this:Show()
			XiaRi_YanMenShow_ParamInit()
			XiaRi_YanMenShow_MoneyUpdate()
			XiaRi_YanMenShow_YuanBaoUpdate()
			XiaRi_YanMenShow_Update(1)
		end
			
		-- näy sinh cái m¾i m£t biên
		if 2 == nOpType then
			-- chú ý npc
			if 1 == bCaredObj then
				local nServerObjID 	= Get_XParam_INT(1)
				if nServerObjID == nil or nServerObjID < 0 then
					if this:IsVisible() then
						XiaRi_YanMenShow_OnClose()
					end
				end
			end
			if this:IsVisible() then
				XiaRi_YanMenShow_ParamInit()
				XiaRi_YanMenShow_Update(0)
			end
		end

		-- l¥n thÑ hai xác nh§n khuông
		if 3 == nOpType then
			local strMsg = Get_XParam_STR(0)
			-- g_nComfirmParam1 = Get_XParam_INT(1)
			-- ["Type"] "Ok" "YesNo"
			MessageBoxSelf3("XiaRi_YanMenShow_OnComfirmedBack", {["Content"] = strMsg,["Type"] = "YesNo", })
		end

	-- ============================================
	-- thông døng ån kh¾p
	elseif ( event == "OBJECT_CARED_EVENT" ) and 1 == bCaredObj then
		if(tonumber(arg0) ~= g_nObjCaredIDClient) then
			return
		end
		-- nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			-- ðóng cØa m£t biên
			XiaRi_YanMenShow_OnClose()
		end	

	-- v§t ph¦m thay ð±i
	elseif ( event == "PACKAGE_ITEM_CHANGED" and this:IsVisible() and 1 == bCaredItem ) then
		-- näy sinh cái m¾i m£t biên
		if this:IsVisible() then
			XiaRi_YanMenShow_Update(0)
		end

	-- ti«n tài thay ð±i
	elseif (event == "UNIT_MONEY" or event == "MONEYJZ_CHANGE") and 1 == bCaredMoney then
		XiaRi_YanMenShow_MoneyUpdate()

	-- nguyên bäo thay ð±i
	elseif event == "UPDATE_YUANBAO" and 1 == bCaredYuanBao then
		XiaRi_YanMenShow_YuanBaoUpdate()

	elseif event == "HIDE_ON_SCENE_TRANSED" then
		XiaRi_YanMenShow_OnClose()
	
	elseif (event == "ADJEST_UI_POS" ) then
		XiaRi_YanMenShow_Frame_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		XiaRi_YanMenShow_Frame_On_ResetPos()
	end
end

--=========================================================
-- m£t biên tham s¯ m¾i b¡t ð¥u hoá
--=========================================================
function XiaRi_YanMenShow_ParamInit()

end

--=========================================================
-- l¥n thÑ hai xác nh§n khuông H°i ði®u  ["Type"]"Ok"phän h°i giá tr¸ có"Ok"; ["Type"]"YesNo"phän h°i giá tr¸ có "Yes""No"
--=========================================================
function XiaRi_YanMenShow_OnComfirmedBack(strRet)
	if nil == strRet then
		return
	end

	if "Yes" == strRet or "Ok" == strRet then

	end

	if "No" == strRet then
		
	end
end

--=========================================================
-- m£t biên ð±i m¾i
--=========================================================
-- !!!reloadscript =XiaRi_YanMenShow
function XiaRi_YanMenShow_Update(bOpen)
	-- PushDebugMessage("X"..XiaRi_YanMenShow_Image1:GetProperty("UnifiedXPosition").."Y"..XiaRi_YanMenShow_Image1:GetProperty("UnifiedYPosition") )
	KillTimer( "XiaRi_YanMenShow_OnTimer()" )
	SetTimer("XiaRi_YanMenShow","XiaRi_YanMenShow_OnTimer()", g_XiaRi_YanMenShow_ShowTime*1000)
	-- XiaRi_YanMenShow_Image1 : Tween_SetInfo("Position", "curve:Liner mode:Once duration:2.0 startx:-800 starty:0 endx:0 endy:0")
	-- XiaRi_YanMenShow_Image1 : Tween_Play("Position", true, true)
	-- XiaRi_YanMenShow_Close : Tween_SetInfo("Position", "curve:Liner mode:Once duration:2.0 startx:-800 starty:0 endx:0 endy:0")
	-- XiaRi_YanMenShow_Close : Tween_Play("Position", true, true)
end

--=========================================================
-- trùng trí m£t biên
--=========================================================
function XiaRi_YanMenShow_Reset()
	-- KillTimer("XiaRi_YanMenShow_OnTweenTimer()")
	-- XiaRi_YanMenShow_Image1 : Tween_Reset("Position", true)
	-- XiaRi_YanMenShow_Image1 : SetProperty("UnifiedXPosition", g_nImagePosX)
	-- XiaRi_YanMenShow_Image1 : SetProperty("UnifiedYPosition", g_nImagePosY)
	KillTimer( "XiaRi_YanMenShow_OnTimer()" )
end

--=========================================================
-- m£t biên xác nh§n cái nút
--=========================================================
function XiaRi_YanMenShow_ConfirmClick()
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "OnUIEvent" )
		Set_XSCRIPT_ScriptID(060225)
		Set_XSCRIPT_Parameter(0, 2)					
		Set_XSCRIPT_Parameter(1, 1)				
		Set_XSCRIPT_ParamCount(2)
	Send_XSCRIPT()
end

function XiaRi_YanMenShow_OnTimer()
	--ðóng cØa ðúng gi¶ khí
	KillTimer( "XiaRi_YanMenShow_OnTimer()" )
	XiaRi_YanMenShow_OnClose()	
end

--=========================================================
-- ðóng cØa m£t biên
--=========================================================
function XiaRi_YanMenShow_OnClose()	
	this:Hide()
	StopCareObject_XiaRi_YanMenShow()
	-- trùng trí
	XiaRi_YanMenShow_Reset()
end

--=========================================================
-- m£t biên che d¤u
-- <Event Name="Hidden" Function="XiaRi_YanMenShow_OnHiden();" />
--=========================================================
function XiaRi_YanMenShow_OnHiden()
	StopCareObject_XiaRi_YanMenShow()
	-- trùng trí
	XiaRi_YanMenShow_Reset()
end

--=========================================================
-- quan tâm thao tác
--=========================================================
function BeginCareObject_XiaRi_YanMenShow()
	-- quan tâm
	this:CareObject(g_nObjCaredIDClient, 1, "XiaRi_YanMenShow")
end

function StopCareObject_XiaRi_YanMenShow()
	-- hüy bö quan tâm
	if nil ~= g_nObjCaredIDClient and g_nObjCaredIDClient > 0 then
		this:CareObject(g_nObjCaredIDClient, 0, "XiaRi_YanMenShow")
	end
	g_nServerObjID = -1
end

--=========================================================
-- ti«n tài näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  ti«n tài sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function XiaRi_YanMenShow_MoneyUpdate()
	-- XiaRi_YanMenShow_HaveJiaoZiNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY_JZ")) )
	-- XiaRi_YanMenShow_HaveGoldNum : SetProperty( "MoneyNumber", tostring(Player:GetData("MONEY")) )
end

--=========================================================
-- nguyên bäo näy sinh cái m¾i: M£t biên ð±i m¾i thuyên chuy¬n mµt l¥n  nguyên bäo sñ ki®n thuyên chuy¬n mµt l¥n
--=========================================================
function XiaRi_YanMenShow_YuanBaoUpdate()
	-- XiaRi_YanMenShow_HaveYuanBaoNum : SetText (tostring(Player:GetData("YUANBAO")))
end

--=========================================================
-- m£t biên v¸ trí
--=========================================================
function XiaRi_YanMenShow_Frame_On_ResetPos()
	XiaRi_YanMenShow_Frame:SetProperty("UnifiedPosition", g_XiaRi_YanMenShow_Frame_UnifiedPosition)
end
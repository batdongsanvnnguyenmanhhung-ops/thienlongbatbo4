--ngû hành trong bäo kh¯ giám  FOR XYJ
--Tiêu Dao TØ nguyên sang
--QQ 857904341
--¡¾×¢Òâ¡¿½âÎöº¯Êý×¢ÊÍÎ»ÓÚPublic/Script/XYJ/FiveElements/FiveElementsSystem.lua
--/////////////////////////////
local		g_ElementsCtrl = {}
local		g_JadeAnimateCtrl = {}
local		g_JadeIconCtrl = {}
local		g_ElementsNameTextCtrl = {}
local		g_ElementsValueTextCtrl = {}
local		g_ElementsJadeExtendCtrl = {}
local		g_ElementsEquipExtendCtrl = {}

local 	g_JadeAnimate = { "BaoJianUI3_Jin" ,"BaoJianUI3_Shui" ,"BaoJianUI3_Mu" ,"BaoJianUI3_Huo" ,"BaoJianUI3_Tu"  }
local 	g_ElementsName =  {"#cfff263Loan Kim Bäo Ng÷c"  ,"#cfff263Vân Thüy Bäo Ng÷c" ,"#cfff263Kiªn Mµc Ng÷c","#cfff263Thiên Höa Bäo Ng÷c" ,"#cfff263TÑc Th± Ng÷c" }

local		g_ElementsImageNone = {

		"set:BaoJianUI1 image:BaoYuJin_Disabled",
		"set:BaoJianUI5 image:BaoYuShui_Disabled",
		"set:BaoJianUI5 image:BaoYuMu_Disabled",
		"set:BaoJianUI5 image:BaoYuHuo_Disabled",
		"set:BaoJianUI5 image:BaoYuTu_Disabled",

}

local 	g_ElementsImage = {
		"set:BaoJianUI1 image:BaoYuJin_Normal",
		"set:BaoJianUI5 image:BaoYuShui_Normal",
		"set:BaoJianUI1 image:BaoYuMu_Normal",
		"set:BaoJianUI5 image:BaoYuHuo_Normal",
		"set:BaoJianUI5 image:BaoYuTu_Normal",
}


local 	g_ElementsValueName = {

	[ 1 ] = {
		"#{ZZZB_150811_166}",
		"#{ZZZB_150811_167}",
		"#{ZZZB_150811_168}",
		"#{ZZZB_150811_169}",
	},

	[ 2 ] = {
		"#{ZZZB_150811_176}",
		"#{ZZZB_150811_177}",
		"#{ZZZB_150811_178}",
		"#{ZZZB_150811_179}",
		"#{ZZZB_150811_172}",
		"#{ZZZB_150811_173}",
		"#{ZZZB_150811_174}",
		"#{ZZZB_150811_175}",
	},

	[ 3 ] = {
		"#{ZYYH_120824_19}",
	},

	[ 4 ] = {
		"#{ZZZB_150811_182}",
		"#{ZZZB_150811_183}",
	},

	[ 5 ] = {
		"#{ZYYH_120824_18}",
	},

}

local	g_RightThreeImage = {

	[ 1 ] = "set:BaoJianUI1 image:DiLongzhu_Disabled",		--?
	[ 2 ] = "set:BaoJianUI1 image:DiLongzhu_Hover",			--?
}

local	g_LeftThreeImage = {

	[ 1 ] = "set:BaoJianUI1 image:TianLongzhu_Disabled",	--?
	[ 2 ] = "set:BaoJianUI1 image:TianLongzhu_Hover",		--?
}

local	g_ElementsCtrl_Parent = {}

local 	g_SelfBaoJian_Frame_UnifiedXPosition
local	g_SelfBaoJian_Frame_UnifiedYPosition

function SelfBaoJian_PreLoad()

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("SELF_FIVE_ELEMENTS_OPEN")
	this:RegisterEvent("FIVEELEMENTS_UPDATE")

	--r¶i ði trß¶ng cänh, tñ ðµng ðóng cØa
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED")
	-- ð±i m¾i trang b¸
	this:RegisterEvent("REFRESH_EQUIP")
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("UPDATE_ACTION")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("MARTIAL_UPDATE")
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP")

end

function SelfBaoJian_OnLoad()

	g_ElementsCtrl[ 1 ] = SelfBaoJian_Frame_Bk1_Icon1
	g_ElementsCtrl[ 2 ] = SelfBaoJian_Frame_Bk2_Icon1
	g_ElementsCtrl[ 3 ] = SelfBaoJian_Frame_Bk3_Icon1
	g_ElementsCtrl[ 4 ] = SelfBaoJian_Frame_Bk4_Icon1
	g_ElementsCtrl[ 5 ] = SelfBaoJian_Frame_Bk5_Icon1

	g_JadeAnimateCtrl[ 1 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk1_Animate1,
		[ 2 ] = SelfBaoJian_Frame_Bk1_Animate2,
		[ 3 ] = SelfBaoJian_Frame_Bk1_Animate3,
		[ 4 ] = SelfBaoJian_Frame_Bk1_Animate4,
		[ 5 ] = SelfBaoJian_Frame_Bk1_Animate5
	}

	g_JadeAnimateCtrl[ 2 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk2_Animate1,
		[ 2 ] = SelfBaoJian_Frame_Bk2_Animate2,
		[ 3 ] = SelfBaoJian_Frame_Bk2_Animate3,
		[ 4 ] = SelfBaoJian_Frame_Bk2_Animate4,
		[ 5 ] = SelfBaoJian_Frame_Bk2_Animate5
	}

	g_JadeAnimateCtrl[ 3 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk3_Animate1,
		[ 2 ] = SelfBaoJian_Frame_Bk3_Animate2,
		[ 3 ] = SelfBaoJian_Frame_Bk3_Animate3,
		[ 4 ] = SelfBaoJian_Frame_Bk3_Animate4,
		[ 5 ] = SelfBaoJian_Frame_Bk3_Animate5
	}

	g_JadeAnimateCtrl[ 4 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk4_Animate1,
		[ 2 ] = SelfBaoJian_Frame_Bk4_Animate2,
		[ 3 ] = SelfBaoJian_Frame_Bk4_Animate3,
		[ 4 ] = SelfBaoJian_Frame_Bk4_Animate4,
		[ 5 ] = SelfBaoJian_Frame_Bk4_Animate5
	}

	g_JadeAnimateCtrl[ 5 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk5_Animate1,
		[ 2 ] = SelfBaoJian_Frame_Bk5_Animate2,
		[ 3 ] = SelfBaoJian_Frame_Bk5_Animate3,
		[ 4 ] = SelfBaoJian_Frame_Bk5_Animate4,
		[ 5 ] = SelfBaoJian_Frame_Bk5_Animate5
	}

	g_JadeIconCtrl[ 1 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk1_Btn1,
		[ 2 ] = SelfBaoJian_Frame_Bk1_Btn2,
		[ 3 ] = SelfBaoJian_Frame_Bk1_Btn3,
		[ 4 ] = SelfBaoJian_Frame_Bk1_Btn4,
		[ 5 ] = SelfBaoJian_Frame_Bk1_Btn5
	}

	g_JadeIconCtrl[ 2 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk2_Btn1,
		[ 2 ] = SelfBaoJian_Frame_Bk2_Btn2,
		[ 3 ] = SelfBaoJian_Frame_Bk2_Btn3,
		[ 4 ] = SelfBaoJian_Frame_Bk2_Btn4,
		[ 5 ] = SelfBaoJian_Frame_Bk2_Btn5
	}

	g_JadeIconCtrl[ 3 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk3_Btn1,
		[ 2 ] = SelfBaoJian_Frame_Bk3_Btn2,
		[ 3 ] = SelfBaoJian_Frame_Bk3_Btn3,
		[ 4 ] = SelfBaoJian_Frame_Bk3_Btn4,
		[ 5 ] = SelfBaoJian_Frame_Bk3_Btn5
	}

	g_JadeIconCtrl[ 4 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk4_Btn1,
		[ 2 ] = SelfBaoJian_Frame_Bk4_Btn2,
		[ 3 ] = SelfBaoJian_Frame_Bk4_Btn3,
		[ 4 ] = SelfBaoJian_Frame_Bk4_Btn4,
		[ 5 ] = SelfBaoJian_Frame_Bk4_Btn5
	}

	g_JadeIconCtrl[ 5 ] = {

		[ 1 ] = SelfBaoJian_Frame_Bk5_Btn1,
		[ 2 ] = SelfBaoJian_Frame_Bk5_Btn2,
		[ 3 ] = SelfBaoJian_Frame_Bk5_Btn3,
		[ 4 ] = SelfBaoJian_Frame_Bk5_Btn4,
		[ 5 ] = SelfBaoJian_Frame_Bk5_Btn5
	}

	g_ElementsNameTextCtrl[ 1 ] = SelfBaoJian_Frame_Btn_text1_1
	g_ElementsNameTextCtrl[ 2 ] = SelfBaoJian_Frame_Btn2_text1_1
	g_ElementsNameTextCtrl[ 3 ] = SelfBaoJian_Frame_Btn3_text1_1
	g_ElementsNameTextCtrl[ 4 ] = SelfBaoJian_Frame_Btn4_text1_1
	g_ElementsNameTextCtrl[ 5 ] = SelfBaoJian_Frame_Btn5_text1_1

	g_ElementsValueTextCtrl[ 1 ] = SelfBaoJian_Frame_Btn_text1_2
	g_ElementsValueTextCtrl[ 2 ] = SelfBaoJian_Frame_Btn2_text1_2
	g_ElementsValueTextCtrl[ 3 ] = SelfBaoJian_Frame_Btn3_text1_2
	g_ElementsValueTextCtrl[ 4 ] = SelfBaoJian_Frame_Btn4_text1_2
	g_ElementsValueTextCtrl[ 5 ] = SelfBaoJian_Frame_Btn5_text1_2

	g_ElementsJadeExtendCtrl[ 1 ] = SelfBaoJian_Frame_Btn_text1_3
	g_ElementsJadeExtendCtrl[ 2 ] = SelfBaoJian_Frame_Btn2_text1_3
	g_ElementsJadeExtendCtrl[ 3 ] = SelfBaoJian_Frame_Btn3_text1_3
	g_ElementsJadeExtendCtrl[ 4 ] = SelfBaoJian_Frame_Btn4_text1_3
	g_ElementsJadeExtendCtrl[ 5 ] = SelfBaoJian_Frame_Btn5_text1_3

	g_ElementsEquipExtendCtrl[ 1 ] = SelfBaoJian_Frame_Btn_text1_4
	g_ElementsEquipExtendCtrl[ 2 ] = SelfBaoJian_Frame_Btn2_text1_4
	g_ElementsEquipExtendCtrl[ 3 ] = SelfBaoJian_Frame_Btn3_text1_4
	g_ElementsEquipExtendCtrl[ 4 ] = SelfBaoJian_Frame_Btn4_text1_4
	g_ElementsEquipExtendCtrl[ 5 ] = SelfBaoJian_Frame_Btn5_text1_4

	g_ElementsCtrl_Parent[ 1 ] = SelfBaoJian_Frame_Bk1
	g_ElementsCtrl_Parent[ 2 ] = SelfBaoJian_Frame_Bk2
	g_ElementsCtrl_Parent[ 3 ] = SelfBaoJian_Frame_Bk3
	g_ElementsCtrl_Parent[ 4 ] = SelfBaoJian_Frame_Bk4
	g_ElementsCtrl_Parent[ 5 ] = SelfBaoJian_Frame_Bk5

	g_SelfBaoJian_Frame_UnifiedXPosition = SelfBaoJian_Frame:GetProperty("UnifiedXPosition")
	g_SelfBaoJian_Frame_UnifiedYPosition = SelfBaoJian_Frame:GetProperty("UnifiedYPosition")

end

function SelfBaoJian_OnEvent(event)

	if event == "UI_COMMAND" and tonumber(arg0) == 2019032701 then
		this:Show()
		SelfBaoJian_Update()
		SelfBaoJian_Refresh_Page_Button()
	end

	if event == "HIDE_ON_SCENE_TRANSED" then
		this:Hide()
		return
	end

	if event == "FIVEELEMENTS_UPDATE"  and this:IsVisible() then
		SelfBaoJian_Update()
		return
	end

	if event == "REFRESH_EQUIP" and this:IsVisible() then

		SelfBaoJian_Update()
		return
	end

	if event == "ADJEST_UI_POS" and this:IsVisible() then
		SelfBaoJian_Frame_On_ResetPos()
		return
	end
	
	if event == "UPDATE_ACTION" and this:IsVisible() then

		SelfBaoJian_Update()
		return
	end

	if event == "VIEW_RESOLUTION_CHANGED" and this:IsVisible() then
		SelfBaoJian_Frame_On_ResetPos()
		return
	end
	
	if(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SelfBaoJian_RefreshWuYiTip()
		return
	end

end

-- näy sinh cái m¾i
function SelfBaoJian_Update()

	local selfUnionPos = Variable:GetVariable("SelfUnionPos")
	if(selfUnionPos ~= nil) then
		SelfBaoJian_Frame:SetProperty("UnifiedPosition", selfUnionPos)
	end

	SelfBaoJian_BaoJian:SetCheck(1)

	for i = 1 , 5 do

		local bElementsActive 	= DataPool:IsFiveElements_ElementsActive( i - 1 )
		local bElementsLevel	= DataPool:GetFiveElements_ElementsLevel( i - 1 )
		local bElementsType		= DataPool:GetFiveElements_ElementsType( i - 1 )
		

		if bElementsLevel > 0 then
			g_ElementsCtrl[ i ]:SetProperty("Image" , g_ElementsImage[ i ])
			local szStr = string.format( "#cfff263%s-c¤p %s", g_ElementsName[ i ], tostring(bElementsLevel) )
			g_ElementsNameTextCtrl[ i ]:SetText(szStr)

			if i == 3 or i == 5 then
				local nElementsValue = DataPool:Lua_GetFiveElementsValueWithEquipAndJade( i - 1 )

				local nValueText = string.format( "%s +%s", g_ElementsValueName[ i ][ 1 ] , nElementsValue  )
				g_ElementsValueTextCtrl[ i ]:SetText(nValueText)

				if bElementsActive == 1 then
					local nAllExtendValue = 0
					for j = 0 , 4 do

						local bJadeType = DataPool:GetFiveElements_JadeType( i - 1  , j )
						
						local nExtendValue = GetFiveElements_JadeExtend( i - 1 ,  bJadeType)
							if nExtendValue then
								nAllExtendValue = nAllExtendValue + nExtendValue
							end
						end

					if nAllExtendValue >= 0 then
						nAllExtendValue = "#c00FFFF +"..tostring(nAllExtendValue).."%"
					else
						nAllExtendValue = "#c00FFFF"..tostring(nAllExtendValue).."%"
					end

					g_ElementsJadeExtendCtrl[ i ]:SetText(tostring(nAllExtendValue))
				else
					g_ElementsJadeExtendCtrl[ i ]:SetText("#c00FFFF+0%")
				end
				g_ElementsJadeExtendCtrl[ i ]:SetToolTip("#{ZZZB_150811_142}")

				local nEquipExtend_1 = DataPool:Lua_GetEquipZhiZunExtend(1)
				local nEquipExtend_2 = DataPool:Lua_GetEquipZhiZunExtend(2)
				g_ElementsEquipExtendCtrl[ i ]:SetText("#c00ccff+"..tostring(nEquipExtend_1 + nEquipExtend_2).."%" )
				g_ElementsEquipExtendCtrl[ i ]:SetToolTip("#{ZZZB_150811_143}")--???????????????

			end

			if i == 1 or i == 2 or i == 4 then
				if g_ElementsValueName[ i ][ bElementsType ] ~= nil then
					local nElementsValue = DataPool:Lua_GetFiveElementsValueWithEquipAndJade( i - 1 )
					local nValueText = string.format( "%s +%s", g_ElementsValueName[ i ][ bElementsType ] , nElementsValue  )
					g_ElementsValueTextCtrl[ i ]:SetText(nValueText)

					if bElementsActive == 1 then
						local nAllExtendValue = 0
						for j = 0 , 4 do
							local bJadeType = DataPool:GetFiveElements_JadeType( i - 1  , j )
							
							local nExtendValue = GetFiveElements_JadeExtend( i - 1 ,  bJadeType)
							if nExtendValue then
								nAllExtendValue = nAllExtendValue + nExtendValue
							end
						end
						
						if nAllExtendValue >= 0 then
							nAllExtendValue = "#c00FFFF +"..tostring(nAllExtendValue)
						else
							nAllExtendValue = "#c00FFFF"..tostring(nAllExtendValue)
						end

						g_ElementsJadeExtendCtrl[ i ]:SetText(tostring(nAllExtendValue).."%")
					else
						g_ElementsJadeExtendCtrl[ i ]:SetText("#c00FFFF+0%")
					end
					g_ElementsJadeExtendCtrl[ i ]:SetToolTip("#{ZZZB_150811_142}")

					local nEquipExtend_1 = DataPool:Lua_GetEquipZhiZunExtend(1)
					local nEquipExtend_2 = DataPool:Lua_GetEquipZhiZunExtend(2)
					g_ElementsEquipExtendCtrl[ i ]:SetText("#c00ccff+"..tostring(nEquipExtend_1 + nEquipExtend_2).."%" )
					g_ElementsEquipExtendCtrl[ i ]:SetToolTip("#{ZZZB_150811_143}")

				end
			end

		else
			g_ElementsCtrl[ i ]:SetProperty("Image" , g_ElementsImageNone[ i ])
			g_ElementsNameTextCtrl[ i ]:SetText(g_ElementsName[ i ])
			g_ElementsValueTextCtrl[ i ]:SetText("#{ZZZB_150811_140}")
			g_ElementsJadeExtendCtrl[ i ]:SetText("")
			g_ElementsEquipExtendCtrl[ i ]:SetText("")
		end

		if bElementsActive == 1 then

			for j = 1 , 5 do

				local bJadeType = DataPool:GetFiveElements_JadeType( i - 1  , j - 1 )
				g_JadeIconCtrl[ i ][ j ]:Hide()

				if g_JadeAnimate[ bJadeType  ] ~= nil then
					g_JadeAnimateCtrl[ i ][ j ]:Show()
					g_JadeAnimateCtrl[ i ][ j ]:SetProperty("Animate" , g_JadeAnimate[ bJadeType  ])
				end
			end
		else
			for j = 1 , 5 do

				g_JadeIconCtrl[ i ][ j ]:Show()
				g_JadeAnimateCtrl[ i ][ j ]:Hide()
			end
		end
	end

	SelfBaoJian_UpdateEquipExtend()

end


function SelfBaoJian_UpdateEquipExtend()

	local nExtendLevel_1 = DataPool:Lua_GetEquipZhiZunExtendLevel( 1 )
	local nExtendLevel_2 = DataPool:Lua_GetEquipZhiZunExtendLevel( 2 )

	--vinh quang 1
	if nExtendLevel_1 == 1 then

		SelfBaoJian_Frame_Bk9_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk9_Icon1:SetToolTip("#{ZZZB_150811_145}" )

		SelfBaoJian_Frame_Bk10_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk10_Icon1:SetToolTip("#{ZZZB_150811_146}")

		SelfBaoJian_Frame_Bk11_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk11_Icon1:SetToolTip("#{ZZZB_150811_148}")

	elseif nExtendLevel_1 == 2 then

		SelfBaoJian_Frame_Bk9_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk9_Icon1:SetToolTip("#{ZZZB_150811_145}")

		SelfBaoJian_Frame_Bk10_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk10_Icon1:SetToolTip("#{ZZZB_150811_147}")

		SelfBaoJian_Frame_Bk11_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk11_Icon1:SetToolTip("#{ZZZB_150811_148}")

	elseif nExtendLevel_1 == 3 then

		SelfBaoJian_Frame_Bk9_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk9_Icon1:SetToolTip("#{ZZZB_150811_145}")

		SelfBaoJian_Frame_Bk10_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk10_Icon1:SetToolTip("#{ZZZB_150811_147}")

		SelfBaoJian_Frame_Bk11_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk11_Icon1:SetToolTip("#{ZZZB_150811_149}")

	else

		SelfBaoJian_Frame_Bk9_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk9_Icon1:SetToolTip("#{ZZZB_150811_144}")

		SelfBaoJian_Frame_Bk10_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk10_Icon1:SetToolTip("#{ZZZB_150811_146}")

		SelfBaoJian_Frame_Bk11_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk11_Icon1:SetToolTip("#{ZZZB_150811_148}")

	end

	if nExtendLevel_2 == 1 then

		SelfBaoJian_Frame_Bk8_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk8_Icon1:SetToolTip("#{ZZZB_150811_151}")

		SelfBaoJian_Frame_Bk7_Icon1:SetProperty("Image" , g_LeftThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk7_Icon1:SetToolTip("#{ZZZB_150811_152}")

		SelfBaoJian_Frame_Bk6_Icon1:SetProperty("Image" , g_LeftThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk6_Icon1:SetToolTip("#{ZZZB_150811_154}")

	elseif nExtendLevel_2 == 2 then

		SelfBaoJian_Frame_Bk8_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk8_Icon1:SetToolTip("#{ZZZB_150811_151}")

		SelfBaoJian_Frame_Bk7_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk7_Icon1:SetToolTip("#{ZZZB_150811_153}")

		SelfBaoJian_Frame_Bk6_Icon1:SetProperty("Image" , g_LeftThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk6_Icon1:SetToolTip("#{ZZZB_150811_154}")

	elseif nExtendLevel_2 == 3 then

		SelfBaoJian_Frame_Bk8_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk8_Icon1:SetToolTip("#{ZZZB_150811_151}")

		SelfBaoJian_Frame_Bk7_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk7_Icon1:SetToolTip("#{ZZZB_150811_153}")

		SelfBaoJian_Frame_Bk6_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk6_Icon1:SetToolTip("#{ZZZB_150811_155}")

	else

		SelfBaoJian_Frame_Bk8_Icon1:SetProperty("Image" , g_LeftThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk8_Icon1:SetToolTip("#{ZZZB_150811_150}")

		SelfBaoJian_Frame_Bk7_Icon1:SetProperty("Image" , g_LeftThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk7_Icon1:SetToolTip("#{ZZZB_150811_152}")

		SelfBaoJian_Frame_Bk6_Icon1:SetProperty("Image" , g_LeftThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk6_Icon1:SetToolTip("#{ZZZB_150811_154}")

	end

end


function SelfBaoJian_UpdateText()

end

function SelfBaoJian_OnClose()

	this:Hide()

end

function SelfBaoJian_Elements_MouseLeave(nIndex)
	PushEvent("UI_COMMAND",2019032603,nIndex)
end

function SelfBaoJian_Elements_MouseEnter(nIndex)

	local SetX= g_ElementsCtrl[nIndex]:GetProperty("AbsoluteXPosition")
		+ g_ElementsCtrl_Parent[nIndex]:GetProperty("AbsoluteXPosition")	+ SelfBaoJian_Frame_Part:GetProperty("AbsoluteXPosition")
		+ SelfBaoJian_Client:GetProperty("AbsoluteXPosition") + SelfBaoJian_Frame_Client:GetProperty("AbsoluteXPosition")
		+ SelfBaoJian_Frame:GetProperty("AbsoluteXPosition")

	local SetY = g_ElementsCtrl[nIndex]:GetProperty("AbsoluteYPosition")
		+ g_ElementsCtrl_Parent[nIndex]:GetProperty("AbsoluteYPosition")	+ SelfBaoJian_Frame_Part:GetProperty("AbsoluteYPosition")
		+ SelfBaoJian_Client:GetProperty("AbsoluteYPosition") + SelfBaoJian_Frame_Client:GetProperty("AbsoluteYPosition")
		+ SelfBaoJian_Frame:GetProperty("AbsoluteYPosition")

	local SetWidth = g_ElementsCtrl[nIndex]:GetProperty("AbsoluteWidth")
	local SetHeight = g_ElementsCtrl[nIndex]:GetProperty("AbsoluteHeight")
	PushEvent("UI_COMMAND",2019032602,nIndex , SetX ,SetY ,tonumber(SetWidth) ,tonumber(SetHeight))
end

--trang b¸
function SelfBaoJian_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	OpenEquip(1)
end

--trân thú
function SelfBaoJian_Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	TogglePetPage()
end

--tß li®u
function SelfBaoJian_SelfData_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	SystemSetup:OpenPrivatePage("self")
end

--ðÑa con
function SelfBaoJian_Infant_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	if DataPool:GetInfantLevel() > 0 then
		PushEvent("UI_COMMAND",890196)
		this:Hide()
	else
		PushDebugMessage("Chßa kích hoÕt ðÑa con")
	end
end

--võ h°n
function SelfBaoJian_Wuhun_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	ToggleWuhunPage();
	this:Hide()
end

--tu luy®n
function SelfBaoJian_Xiulian_Page_Switch()
    local nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
		XiuLianPage();
		this:Hide()
	else
	    SelfBaoJian_Xiulian:SetCheck(0)
	    PushDebugMessage("#{XL_090707_62}")
	end
end

--bí t¸ch
function SelfBaoJian_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019041101)
	this:Hide()
end

--chân nguyên
function SelfBaoJian_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019032801)
	this:Hide()
end

--kinh mÕch
function SelfBaoJian_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",201808020)
	this:Hide()
end

--Th¥n Ðïnh
function  SelfBaoJian_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019020801)
	this:Hide()
end

--hi®p ¤n
function  SelfBaoJian_JueWei_Page_Switch()
	-- c¤p b§c hÕn chª
	if ( Player:GetData("LEVEL") < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" )
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("JunXie")
		Set_XSCRIPT_ScriptID(880006)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
	this:Hide();
end

--kÜ th×a
function SelfBaoJian_Armor_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2022110701)
	this:Hide();
end

--m£t khác
function SelfBaoJian_OtherInfo_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	OtherInfoPage()
end

function SelfBaoJian_Refresh_Page_Button()

	local nLevel =Player:GetData("LEVEL")

	--Th¥n Ðïnh
	if ( nLevel < 15 ) then
		SelfBaoJian_ShenDing:Disable()
		SelfBaoJian_ShenDing_tips:Show()
	else
		SelfBaoJian_ShenDing:Enable()
		SelfBaoJian_ShenDing_tips:Hide()
	end

	--ðÑa con
--	local InfantCount = Infant:GetInfantCount()
--	if ( nLevel < 50 ) or InfantCount<=0 then
--		SelfBaoJian_Infant:Disable()
--		SelfBaoJian_Infant_tips:Show()
--	else
--		SelfBaoJian_Infant:Enable()
--		SelfBaoJian_Infant_tips:Hide()
--	end

	--võ h°n
--	if ( nLevel < 65 ) then
--		SelfBaoJian_Wuhun:Disable()
--		SelfBaoJian_Wuhun_tips:Show()
--	else
		SelfBaoJian_Wuhun:Enable()
		SelfBaoJian_Wuhun_tips:Hide()
--	end

	--tu luy®n
	if ( nLevel < 70 ) then
		SelfBaoJian_Xiulian:Disable()
		SelfBaoJian_Xiulian_tips:Show()
	else
		SelfBaoJian_Xiulian:Enable()
		SelfBaoJian_Xiulian_tips:Hide()
	end

	--bí t¸ch
	if ( nLevel < 75 ) then
		SelfBaoJian_Miji:Disable()
		SelfBaoJian_Miji_tips:Show()
	else
		SelfBaoJian_Miji:Enable()
		SelfBaoJian_Miji_tips:Hide()
	end

	--chân nguyên
	if ( nLevel < 80 ) then
		SelfBaoJian_ZhenYuan:Disable()
		SelfBaoJian_ZhenYuan_tips:Show()
	else
		SelfBaoJian_ZhenYuan:Enable()
		SelfBaoJian_ZhenYuan_tips:Hide()
	end

	--kinh mÕch
	if ( nLevel < 90 ) then
		SelfBaoJian_JingMai:Disable()
		SelfBaoJian_JingMai_tips:Show()
	else
		SelfBaoJian_JingMai:Enable()
		SelfBaoJian_JingMai_tips:Hide()
	end

	--ngû hành trong bäo kh¯ giám
	if ( nLevel < 85 ) then
		SelfBaoJian_BaoJian:Disable()
		SelfBaoJian_BaoJian_tips:Show()
	else
		SelfBaoJian_BaoJian:Enable()
		SelfBaoJian_BaoJian_tips:Hide()
	end
	
	--võ ý
	if (nLevel >= 85) then
		SelfBaoJian_WuYi:Enable()
		SelfBaoJian_WuYi_tips:Hide()
	else
		SelfBaoJian_WuYi:Disable()
		SelfBaoJian_WuYi_tips:Show()
	end
	SelfBaoJian_RefreshWuYiTip()
	--chín tinh th¥n khí DIYkÛ nång
	if (nLevel >= 85) then
		SelfBaoJian_ShenQi:Enable()
		SelfBaoJian_ShenQi_tips:Hide()
	else
		SelfBaoJian_ShenQi:Disable()
		SelfBaoJian_ShenQi_tips:Show()
	end
	
	
	--hi®p ¤n
	if ( nLevel < 85 ) then
		SelfBaoJian_JunXian:Disable()
		SelfBaoJian_JunXian_tips:Show()
	else
		SelfBaoJian_JunXian:Enable()
		SelfBaoJian_JunXian_tips:Hide()
	end

end

function SelfBaoJian_OpenWuYi()
	local nLevel = Player:GetData("LEVEL")
	if nLevel < 85 then
		PushDebugMessage("Chßa m· ra võ ý h® th¯ng")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "WUYI_dakai" );
		Set_XSCRIPT_ScriptID( 900002 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();	
end

function SelfBaoJian_Frame_On_ResetPos()

	SelfBaoJian_Frame:SetProperty("UnifiedXPosition", g_SelfBaoJian_Frame_UnifiedXPosition)
	SelfBaoJian_Frame:SetProperty("UnifiedYPosition", g_SelfBaoJian_Frame_UnifiedYPosition)

end

-- chín tinh th¥n khí DIYkÛ nång
function SelfBaoJian_OpenShenQi()
	local nLevel =Player:GetData("LEVEL")
	if (nLevel < 85) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name( "SuperWeaponDIYSkill_OpenUI" ); 	
		Set_XSCRIPT_ScriptID( 892471 );
		Set_XSCRIPT_ParamCount( 0 );
	Send_XSCRIPT()
	this:Hide();
end

function SelfBaoJian_RefreshWuYiTip()
--	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
--	local nLastTip = MaritialSys:GetLastDayMonsterTip()
--	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
--		SelfBaoJian_WuYi_Buttontips:Show()
--	else
--		SelfBaoJian_WuYi_Buttontips:Hide()
--	end
end


function GetFiveElements_JadeExtend(nIndex,bJadeType)
	--nIndex 0 - 4
	--bJadeType 0 - 4
	if nIndex < 0 or nIndex > 4 then
		return 0
	end
	if bJadeType < 0 or bJadeType > 5 then
		return 0
	end
	if bJadeType == 0 then
		return 0
	end
	local DataTable = {
		[0] = {5,0,0,0,20},
		[1] = {20,5,0,0,0},
		[2] = {0,20,5,0,0},
		[3] = {0,0,20,5,0},
		[4] = {0,0,0,20,5},
	}
	if DataTable[nIndex][bJadeType] ~= nil then
		return DataTable[nIndex][bJadeType]
	end
	return 0
end
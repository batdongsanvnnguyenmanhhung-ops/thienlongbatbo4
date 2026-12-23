
local		g_ElementsCtrl = {}
local		g_JadeAnimateCtrl = {}
local		g_JadeIconCtrl = {}
local		g_ElementsNameTextCtrl = {}
local		g_ElementsValueTextCtrl = {}
local		g_ElementsJadeExtendCtrl = {}
local		g_ElementsEquipExtendCtrl = {}

local 	g_JadeAnimate = { "BaoJianUI3_Jin" ,"BaoJianUI3_Shui" ,"BaoJianUI3_Mu" ,"BaoJianUI3_Huo" ,"BaoJianUI3_Tu"  }
local 	g_ElementsName =  {"#{ZZZB_150811_118}"  ,"#{ZZZB_150811_120}" ,"#{ZZZB_150811_119}","#{ZZZB_150811_121}" ,"#{ZZZB_150811_122}" }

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
		"#{ZZZB_150811_172}",
		"#{ZZZB_150811_173}",
		"#{ZZZB_150811_174}",
		"#{ZZZB_150811_175}",
		"#{ZZZB_150811_176}",
		"#{ZZZB_150811_177}",
		"#{ZZZB_150811_178}",
		"#{ZZZB_150811_179}",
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

	[ 1 ] = "set:BaoJianUI1 image:DiLongzhu_Disabled",		--Ãð
	[ 2 ] = "set:BaoJianUI1 image:DiLongzhu_Hover",			--ÁÁ
}

local	g_LeftThreeImage = {

	[ 1 ] = "set:BaoJianUI1 image:TianLongzhu_Disabled",	--Ãð
	[ 2 ] = "set:BaoJianUI1 image:TianLongzhu_Hover",		--ÁÁ
}

local	g_ElementsCtrl_Parent = {}

local 	g_SelfBaoJian_Frame_UnifiedXPosition
local	g_SelfBaoJian_Frame_UnifiedYPosition

function SelfBaoJian_PreLoad()

	this:RegisterEvent("SELF_FIVE_ELEMENTS_OPEN")
	this:RegisterEvent("FIVEELEMENTS_UPDATE")

	--Àë¿ª³¡¾°£¬×Ô¶¯¹Ø±Õ
	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)
	-- ¸üÐÂ×°±¸
	this:RegisterEvent("REFRESH_EQUIP")
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent("MARTIAL_UPDATE",false)
	this:RegisterEvent("MARTIAL_HIDE_ZHAOHUI_TIP",false)
	this:RegisterEvent("UPDATE_TOY_TIP", false)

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

	if event == "SELF_FIVE_ELEMENTS_OPEN" then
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

	if event == "VIEW_RESOLUTION_CHANGED" and this:IsVisible() then
		SelfBaoJian_Frame_On_ResetPos()
		return
	end
	
	if(event == "MARTIAL_UPDATE" or event == "MARTIAL_HIDE_ZHAOHUI_TIP") then
		SelfBaoJian_RefreshWuYiTip()
		return
	end

	if event == "UPDATE_TOY_TIP" then
		SelfBaoJian_RefreshOtherInfoTip()
	end
end

-- Ë¢ÐÂ
function SelfBaoJian_Update()

	local selfUnionPos = Variable:GetVariable("SelfUnionPos")
	if(selfUnionPos ~= nil) then
		SelfBaoJian_Frame:SetProperty("UnifiedPosition", selfUnionPos)
	end

	SelfBaoJian_BaoJian:SetCheck(1)

	for i = 1 , 5 do

		local bElementsActive 	= Player:IsFiveElements_ElementsActive( i - 1 )
		local bElementsLevel	= Player:GetFiveElements_ElementsLevel( i - 1 )
		local bElementsType		= Player:GetFiveElements_ElementsType( i - 1 )

		if bElementsLevel > 0 then
			g_ElementsCtrl[ i ]:SetProperty("Image" , g_ElementsImage[ i ])
			local szStr = ScriptGlobal_Format( "#{ZZZB_150811_139}", g_ElementsName[ i ], tostring(bElementsLevel) )
			g_ElementsNameTextCtrl[ i ]:SetText(szStr)

			if i == 3 or i == 5 then

				local nElementsValue = DataPool:Lua_GetFiveElementsValueWithEquipAndJade( i - 1 )

				local nValueText = ScriptGlobal_Format( "#{ZZZB_150811_141}", g_ElementsValueName[ i ][ 1 ] , nElementsValue )
				g_ElementsValueTextCtrl[ i ]:SetText(nValueText)

				if bElementsActive == 1 then
					local nAllExtendValue = 0
					for j = 0 , 4 do

						local bJadeType = Player:GetFiveElements_JadeType( i - 1  , j )
						local nExtendValue = Player:GetFiveElements_JadeExtend( i - 1 ,  bJadeType)
						if nExtendValue then
							nAllExtendValue = nAllExtendValue + nExtendValue
						end
					end

					if nAllExtendValue >= 0 then
						nAllExtendValue = "#c00FFFF+"..tostring(nAllExtendValue).."%"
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
				g_ElementsEquipExtendCtrl[ i ]:SetToolTip("#{ZZZB_150811_143}")

			end

			if i == 1 or i == 2 or i == 4 then
				if g_ElementsValueName[ i ][ bElementsType ] ~= nil then

					local nElementsValue = DataPool:Lua_GetFiveElementsValueWithEquipAndJade( i - 1 )

					local nValueText = ScriptGlobal_Format( "#{ZZZB_150811_141}", g_ElementsValueName[ i ][ bElementsType ] , nElementsValue )
					g_ElementsValueTextCtrl[ i ]:SetText(nValueText)

					if bElementsActive == 1 then
						local nAllExtendValue = 0
						for j = 0 , 4 do

							local bJadeType = Player:GetFiveElements_JadeType( i - 1  , j )
							local nExtendValue = Player:GetFiveElements_JadeExtend( i - 1 ,  bJadeType)
							if nExtendValue then
								nAllExtendValue = nAllExtendValue + nExtendValue
							end
						end

						if nAllExtendValue >= 0 then
							nAllExtendValue = "#c00FFFF+"..tostring(nAllExtendValue)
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

				local bJadeType = Player:GetFiveElements_JadeType( i - 1  , j - 1 )
				g_JadeIconCtrl[ i ][ j ]:Hide()

				if g_JadeAnimate[ bJadeType + 1 ] ~= nil then
					g_JadeAnimateCtrl[ i ][ j ]:Show()
					g_JadeAnimateCtrl[ i ][ j ]:SetProperty("Animate" , g_JadeAnimate[ bJadeType + 1 ])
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

	--ÈÙÒ«1
	if nExtendLevel_1 == 1 then

		SelfBaoJian_Frame_Bk9_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk9_Icon1:SetToolTip("#{ZZZB_150811_145}" )

		SelfBaoJian_Frame_Bk10_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk10_Icon1:SetToolTip("#{ZZZB_150811_146}")

		SelfBaoJian_Frame_Bk11_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk11_Icon1:SetToolTip("#{ZZZB_150811_148}")

	elseif nExtendLevel_1 == 2 then

		SelfBaoJian_Frame_Bk9_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk9_Icon1:SetToolTip("#{ZZZB_150811_147}")

		SelfBaoJian_Frame_Bk10_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk10_Icon1:SetToolTip("#{ZZZB_150811_147}")

		SelfBaoJian_Frame_Bk11_Icon1:SetProperty("Image" , g_RightThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk11_Icon1:SetToolTip("#{ZZZB_150811_148}")

	elseif nExtendLevel_1 == 3 then

		SelfBaoJian_Frame_Bk9_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk9_Icon1:SetToolTip("#{ZZZB_150811_149}")

		SelfBaoJian_Frame_Bk10_Icon1:SetProperty("Image" , g_RightThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk10_Icon1:SetToolTip("#{ZZZB_150811_149}")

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
		SelfBaoJian_Frame_Bk8_Icon1:SetToolTip("#{ZZZB_150811_153}")

		SelfBaoJian_Frame_Bk7_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk7_Icon1:SetToolTip("#{ZZZB_150811_153}")

		SelfBaoJian_Frame_Bk6_Icon1:SetProperty("Image" , g_LeftThreeImage[ 1 ])
		SelfBaoJian_Frame_Bk6_Icon1:SetToolTip("#{ZZZB_150811_154}")

	elseif nExtendLevel_2 == 3 then

		SelfBaoJian_Frame_Bk8_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk8_Icon1:SetToolTip("#{ZZZB_150811_155}")

		SelfBaoJian_Frame_Bk7_Icon1:SetProperty("Image" , g_LeftThreeImage[ 2 ])
		SelfBaoJian_Frame_Bk7_Icon1:SetToolTip("#{ZZZB_150811_155}")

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

	Lua_CloseFiveElementsTip(0 , nIndex)
end

function SelfBaoJian_Elements_MouseEnter(nIndex)

	if SystemSetup:IsClassic() == 1 then
		local SetX= g_ElementsCtrl[nIndex]:GetProperty("AbsoluteXPosition")
			+ g_ElementsCtrl_Parent[nIndex]:GetProperty("AbsoluteXPosition") + SelfBaoJian_Frame_Part:GetProperty("AbsoluteXPosition")
			+ SelfBaoJian_Client:GetProperty("AbsoluteXPosition") + SelfBaoJian_Frame_Client:GetProperty("AbsoluteXPosition")
			+ SelfBaoJian_Frame:GetProperty("AbsoluteXPosition")

		local SetY = g_ElementsCtrl[nIndex]:GetProperty("AbsoluteYPosition")
			+ g_ElementsCtrl_Parent[nIndex]:GetProperty("AbsoluteYPosition")	+ SelfBaoJian_Frame_Part:GetProperty("AbsoluteYPosition")
			+ SelfBaoJian_Client:GetProperty("AbsoluteYPosition") + SelfBaoJian_Frame_Client:GetProperty("AbsoluteYPosition")
			+ SelfBaoJian_Frame:GetProperty("AbsoluteYPosition")

		local SetWidth = g_ElementsCtrl[nIndex]:GetProperty("AbsoluteWidth")
		local SetHeight = g_ElementsCtrl[nIndex]:GetProperty("AbsoluteHeight")
		Lua_OpenFiveElementsTip(0 , nIndex , SetX ,SetY ,tonumber(SetWidth) ,tonumber(SetHeight))
	else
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
		Lua_OpenFiveElementsTip(0 , nIndex , SetX ,SetY ,tonumber(SetWidth) ,tonumber(SetHeight))
	end


end

--×°±¸
function SelfBaoJian_SelfEquip_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	OpenEquip(1)
end

--ÕäÊÞ
function SelfBaoJian_Pet_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	TogglePetPage()
end

--×ÊÁÏ
function SelfBaoJian_SelfData_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	SystemSetup:OpenPrivatePage("self")
end

--×ÓÅ®
function SelfBaoJian_Infant_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	local bRet = Infant:ToggleInfantPage()
	if bRet == 1 then
		this:Hide()
	else
		SelfBaoJian_Infant:SetCheck(0)
	end
end

--Îä»ê
function SelfBaoJian_Wuhun_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	ToggleWuhunPage()
end

--ÐÞÁ¶
function SelfBaoJian_Xiulian_Page_Switch()
    local nLevel = Player:GetData("LEVEL")
	if(nLevel >= 70) then
		Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
		XiuLianPage()
	else
	    SelfBaoJian_Xiulian:SetCheck(0)
	    PushDebugMessage("#{XL_090707_62}")
	end
end

--ÃØ¼®
function SelfBaoJian_Miji_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	local nRet = OpenMijiPage()
	if nRet ~= 1 then
		SelfBaoJian_Miji:SetCheck(0)
	end
end

--ÕæÔª
function SelfBaoJian_ZhenYuan_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	local bRet = Pneuma:ToggleZhenYuanPage()
	if bRet ~= 1 then
		SelfBaoJian_ZhenYuan:SetCheck(0)
	end
end

--¾­Âö
function SelfBaoJian_JingMai_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	local nRet = OpenJingMaiPage()
	if nRet ~= 1 then
		SelfBaoJian_JingMai:SetCheck(0)
	end
end

--Éñ¶¦
function  SelfBaoJian_ShenDing_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	local nRet = OpenShenDingPage()
	if nRet ~= 1 then
		SelfBaoJian_ShenDing:SetCheck(0)
	end
end

--ÏÀÓ¡
function  SelfBaoJian_JueWei_Page_Switch()
	-- µÈ¼¶ÏÞÖÆ
	if ( Player:GetLevel() < 85 ) then
		PushDebugMessage( "#{JXJW_140822_20}" )
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	local bRet = OpenJunXianPage()
	if ( bRet == 1 ) then
		this:Hide()
	else
		SelfBaoJian_JunXian:SetCheck(0)
	end
end

--Æï³Ë
function SelfBaoJian_Ride_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	OpenRidePage()
end

--ÆäËû
function SelfBaoJian_OtherInfo_Page_Switch()
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	OtherInfoPage()
end

function SelfBaoJian_Refresh_Page_Button()

	local nLevel =Player:GetLevel()

	--Éñ¶¦
	if ( nLevel < 15 ) then
		SelfBaoJian_ShenDing:Disable()
		SelfBaoJian_ShenDing_tips:Show()
	else
		SelfBaoJian_ShenDing:Enable()
		SelfBaoJian_ShenDing_tips:Hide()
	end

	--×ÓÅ®
	local InfantCount = Infant:GetInfantCount()
	if ( nLevel < 50 ) or InfantCount<=0 then
		SelfBaoJian_Infant:Disable()
		SelfBaoJian_Infant_tips:Show()
	else
		SelfBaoJian_Infant:Enable()
		SelfBaoJian_Infant_tips:Hide()
	end

	--Îä»ê
--	if ( nLevel < 65 ) then
--		SelfBaoJian_Wuhun:Disable()
--		SelfBaoJian_Wuhun_tips:Show()
--	else
		SelfBaoJian_Wuhun:Enable()
		SelfBaoJian_Wuhun_tips:Hide()
--	end

	--ÐÞÁ¶
	if ( nLevel < 70 ) then
		SelfBaoJian_Xiulian:Disable()
		SelfBaoJian_Xiulian_tips:Show()
	else
		SelfBaoJian_Xiulian:Enable()
		SelfBaoJian_Xiulian_tips:Hide()
	end

	--ÃØ¼®
	local ret=DataPool:Lua_IsMissionHaveDone(1651)
	if ( nLevel < 75 ) or ret==0 then
		SelfBaoJian_Miji:Disable()
		SelfBaoJian_Miji_tips:Show()
	else
		SelfBaoJian_Miji:Enable()
		SelfBaoJian_Miji_tips:Hide()
	end

	--ÕæÔª
	local ret=DataPool:Lua_IsMissionHaveDone(1600)
	if ( nLevel < 40 ) or ret==0 then
		SelfBaoJian_ZhenYuan:Disable()
		SelfBaoJian_ZhenYuan_tips:Show()
	else
		SelfBaoJian_ZhenYuan:Enable()
		SelfBaoJian_ZhenYuan_tips:Hide()
	end

	--ÏÀÓ¡
	if ( nLevel < 85 ) then
		SelfBaoJian_JunXian:Disable()
		SelfBaoJian_JunXian_tips:Show()
	else
		SelfBaoJian_JunXian:Enable()
		SelfBaoJian_JunXian_tips:Hide()
	end

	--¾­Âö
	local ret=DataPool:Lua_IsMissionHaveDone(1554)
	if ( nLevel < 90 ) or ret==0  then
		SelfBaoJian_JingMai:Disable()
		SelfBaoJian_JingMai_tips:Show()
	else
		SelfBaoJian_JingMai:Enable()
		SelfBaoJian_JingMai_tips:Hide()
	end

	--ÎåÐÐ±¦¼ø
	if ( nLevel < 85 ) then
		SelfBaoJian_BaoJian:Disable()
		SelfBaoJian_BaoJian_tips:Show()
	else
		SelfBaoJian_BaoJian:Enable()
		SelfBaoJian_BaoJian_tips:Hide()
	end
	
	--ÎäÒâ
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nLevel >= 85) then
		SelfBaoJian_WuYi:Enable()
		SelfBaoJian_WuYi_tips:Hide()
	else
		SelfBaoJian_WuYi:Disable()
		SelfBaoJian_WuYi_tips:Show()
	end
	SelfBaoJian_RefreshWuYiTip()
	--¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
	if(DataPool:Lua_IsMissionHaveDone(1950) == 1) then
		SelfBaoJian_ShenQi:Enable()
		SelfBaoJian_ShenQi_tips:Hide()
	else
		SelfBaoJian_ShenQi:Disable()
		SelfBaoJian_ShenQi_tips:Show()
	end
	SelfBaoJian_RefreshOtherInfoTip()
	
	if nLevel >= 85 and DataPool:Lua_IsMissionHaveDone(1564) == 1 then
		SelfBaoJian_Armor:Enable()
		SelfBaoJian_Armor_tips:Hide()
	else
		SelfBaoJian_Armor:Disable()
		SelfBaoJian_Armor_tips:Show()
	end
end

function SelfBaoJian_OpenWuYi()
	local nLevel =Player:GetLevel()
	if(MaritialSys:HasFinishWuYiMisson() ~= 1 or nLevel < 85) then
		PushDebugMessage("Chßa m· H® Th¯ng Võ Ý")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("MARTIAL_SHOWWUYI")
end

function SelfBaoJian_Frame_On_ResetPos()

	SelfBaoJian_Frame:SetProperty("UnifiedXPosition", g_SelfBaoJian_Frame_UnifiedXPosition)
	SelfBaoJian_Frame:SetProperty("UnifiedYPosition", g_SelfBaoJian_Frame_UnifiedYPosition)

end

-- ¾ÅÐÇÉñÆ÷DIY¼¼ÄÜ
function SelfBaoJian_OpenShenQi()
	local nLevel =Player:GetLevel()
	if(DataPool:Lua_IsMissionHaveDone(1950) ~= 1) then
		PushDebugMessage("#{JXSQ_170804_85}")
		return
	end
	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1);
	--PushEvent("SUPERWEAPONDIYSKILL_OPENUI")	
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_ParamCount(0)
	Send_XSCRIPT()
end

function SelfBaoJian_RefreshWuYiTip()
	local nMonsterNum,nReward = MaritialSys:GetLastDayMonster()
	local nLastTip = MaritialSys:GetLastDayMonsterTip()
	if(MaritialSys:HasFinishWuYiMisson() == 1 and nMonsterNum > 0 and nLastTip == 1) then
		SelfBaoJian_WuYi_Buttontips:Show()
	else
		SelfBaoJian_WuYi_Buttontips:Hide()
	end
end

function SelfBaoJian_RefreshOtherInfoTip()
	local flag = 0
	if Exterior:LuaFnIsHaveToyShowTip() == 1 then
		flag = 1
	end
	
	if flag == 1 then
		SelfBaoJian_OtherInfo_ButtonTips:Show()
	else
		SelfBaoJian_OtherInfo_ButtonTips:Hide()
	end
end

--ÄÚ¼×
function SelfBaoJian_Armor_Page_Switch()
	local nLevel = Player:GetLevel()
	if nLevel < 85 then
		PushDebugMessage("#{NJBZ_220816_13}")
		return
	end
	
	if DataPool:Lua_IsMissionHaveDone(1564) ~= 1 then
		PushDebugMessage("#{NJBZ_220816_14}")
		return
	end

	Variable:SetVariable("SelfUnionPos", SelfBaoJian_Frame:GetProperty("UnifiedPosition"), 1)
	LuaFnOpenUnderArmour("self")
end
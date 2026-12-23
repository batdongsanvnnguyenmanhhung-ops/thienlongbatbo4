local g_WindowType = -1    -- 0 : ??  1 : ???
local g_ElementsIndex = -1

local 	g_JadeAnimate = { "BaoJianUI3_Jin" ,"BaoJianUI3_Shui" ,"BaoJianUI3_Mu" ,"BaoJianUI3_Huo" ,"BaoJianUI3_Tu"  }
local	g_JadeAnimateCtrl = {}
local	g_JadeIconCtrl = {}
local 	g_JadeText = {}

local g_TitleName = { "#{ZZZB_150811_126}" , "#{ZZZB_150811_128}","#{ZZZB_150811_127}","#{ZZZB_150811_129}","#{ZZZB_150811_130}" }
local g_ElementsImage = {

	"set:BaoJianUI image:BaoJianUI_00",
	"set:BaoJianUI image:BaoJianUI_01",
	"set:BaoJianUI image:BaoJianUI_02",
	"set:BaoJianUI image:BaoJianUI_03",
	"set:BaoJianUI1 image:BaoJianUI_04",
}

local 	g_JadeName =  {
	"#cfff263Loan Kim Nguyên Khí: #H",
	"#cfff263Vân Thüy Nguyên Khí: #H",	
	"#cfff263Kiªn Mµc Nguyên Khí: #H",					
	"#cfff263Thiên Höa Nguyên Khí: #H",
	"#cfff263TÑc Th± Nguyên Khí: #H",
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
	
--=========
--PreLoad==
--=========
function SelfBaoJian_Tips_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("TARGET_FIVEELEMENTS_TIP_OPEN")
	this:RegisterEvent("SELF_FIVEELEMENTS_TIP_CLOSE")
	this:RegisterEvent("TARGET_FIVEELEMENTS_TIP_CLOSE")
end
--=========
--OnLoad
--=========
function SelfBaoJian_Tips_OnLoad()

	g_JadeAnimateCtrl = {
	
		[ 1 ] = SelfBaoJian_Tips_Bk1_Animate1,
		[ 2 ] = SelfBaoJian_Tips_Bk2_Animate1,
		[ 3 ] = SelfBaoJian_Tips_Bk3_Animate1,
		[ 4 ] = SelfBaoJian_Tips_Bk4_Animate1,
		[ 5 ] = SelfBaoJian_Tips_Bk5_Animate1,
	}
	
	g_JadeIconCtrl = {
	
		[ 1 ] = SelfBaoJian_Tips_Bk1_Btn1,
		[ 2 ] = SelfBaoJian_Tips_Bk2_Btn1,
		[ 3 ] = SelfBaoJian_Tips_Bk3_Btn1,
		[ 4 ] = SelfBaoJian_Tips_Bk4_Btn1,
		[ 5 ] = SelfBaoJian_Tips_Bk5_Btn1,
	}
	
	g_JadeText[ 1 ] = SelfBaoJian_Tips_Bk1_Text
	g_JadeText[ 2 ] = SelfBaoJian_Tips_Bk2_Text
	g_JadeText[ 3 ] = SelfBaoJian_Tips_Bk3_Text
	g_JadeText[ 4 ] = SelfBaoJian_Tips_Bk4_Text
	g_JadeText[ 5 ] = SelfBaoJian_Tips_Bk5_Text
	
end
--=========
--OnEvent
--=========
function SelfBaoJian_Tips_OnEvent(event)

	if event ==  "UI_COMMAND" and tonumber(arg0) == 2019032602 then
		
		g_WindowType = 0
		g_ElementsIndex = tonumber(arg1)
		local SetX = tonumber(arg2)
		local SetY = tonumber(arg3)
		local SetWidth = tonumber(arg4)
		local SetHeight = tonumber(arg5)
		SelfBaoJian_Tips_Update_Self()
		SelfBaoJian_Tips_AdjustPosition(SetX,SetY,SetWidth,SetHeight)
		this:Show()
		return
	end
	
	if event ==  "UI_COMMAND" and tonumber(arg0) == 1000000084 then
		
		g_WindowType = 1
		g_ElementsIndex = tonumber(arg1)
		local SetX = tonumber(arg2)
		local SetY = tonumber(arg3)
		local SetWidth = tonumber(arg4)
		local SetHeight = tonumber(arg5)
		SelfBaoJian_Tips_Update_Other()
		SelfBaoJian_Tips_AdjustPosition(SetX,SetY,SetWidth,SetHeight)
		this:Show()
		return
	end
	
	if event ==  "UI_COMMAND" and tonumber(arg0) == 2019032603 and this:IsVisible() then
		this:Hide()
		return
	end
	
	if event ==  "UI_COMMAND" and tonumber(arg0) == 1000000085 and this:IsVisible() then
		this:Hide()
		return
	end
	
end
--=========
--Update UI
--=========
function SelfBaoJian_Tips_Update_Self()
	
	if g_ElementsIndex >= 1 and g_ElementsIndex <= 5 then
		
		SelfBaoJian_Tips_Title:SetText(g_TitleName[ g_ElementsIndex ] )
		SelfBaoJian_Tips_Icon:SetProperty("Image" ,g_ElementsImage[ g_ElementsIndex ]  )
	
		local bElementsActive = DataPool:IsFiveElements_ElementsActive( g_ElementsIndex - 1 )
		local bElementsType	= DataPool:GetFiveElements_ElementsType( g_ElementsIndex - 1 )
		local bElementsLevel = DataPool:GetFiveElements_ElementsLevel( g_ElementsIndex - 1 )
		
		if bElementsLevel > 0 then
			local strElementsLevel = string.format( "#cfff263C¤p ngßng tø: %s", bElementsLevel)
			SelfBaoJian_Tips_Title1_Text:SetText(strElementsLevel)
			
			if g_ElementsIndex == 3 or g_ElementsIndex == 5 then
				
				local nElementsValue = DataPool:Lua_GetFiveElementsBaseValue( g_ElementsIndex - 1 )
				
				local nValueText = "#cfff263Thuµc tính c½ bän: "..g_ElementsValueName[ g_ElementsIndex ][ 1 ].." +"..tostring(nElementsValue)
				SelfBaoJian_Tips_Title1_Text1:SetText(nValueText)

			end
			
			if g_ElementsIndex == 1 or g_ElementsIndex == 2 or g_ElementsIndex == 4 then
				if g_ElementsValueName[ g_ElementsIndex ][ bElementsType ] ~= nil then
					
					local nElementsValue = DataPool:Lua_GetFiveElementsBaseValue( g_ElementsIndex - 1 )
					
					local nValueText = "#cfff263Thuµc tính c½ bän: "..g_ElementsValueName[ g_ElementsIndex ][ bElementsType ].." +"..tostring(nElementsValue)
					SelfBaoJian_Tips_Title1_Text1:SetText(nValueText)

				end
			end
	
		else
			local strElementsLevel = string.format( "#cfff263C¤p ngßng tø: %s", "#{ZZZB_150811_332}")
			SelfBaoJian_Tips_Title1_Text:SetText(strElementsLevel)
			SelfBaoJian_Tips_Title1_Text1:SetText("#{ZZZB_150811_300}")
		end
		
		
		local nAllJadeExtend = 0
		
		if bElementsActive == 1 then
			
			for i = 1 , 5 do
					
				local bJadeType = DataPool:GetFiveElements_JadeType( g_ElementsIndex - 1  , i  - 1)
				
				g_JadeIconCtrl[ i ]:Hide()

				if bJadeType >= 0 and bJadeType <= 5 then
					g_JadeAnimateCtrl[ i ]:Show()
					g_JadeAnimateCtrl[ i ]:SetProperty("Animate" , g_JadeAnimate[ bJadeType])
					
					local nExtendValue = GetFiveElements_JadeExtend( g_ElementsIndex - 1 ,  bJadeType)
					local strExtendValue = tostring(nExtendValue)
					if nExtendValue >= 0 then
						strExtendValue = "+"..strExtendValue
					end
					
					local jadeStr = g_JadeName[ bJadeType]..strExtendValue.."%"
					g_JadeText[ i ]:SetText(jadeStr)
					
					nAllJadeExtend = nAllJadeExtend + nExtendValue
				end
		
			end
			
		else
			for i = 1 , 5 do
			
				g_JadeIconCtrl[ i ]:Show()
				g_JadeAnimateCtrl[ i ]:Hide()
				
				g_JadeText[ i ]:SetText("#{ZZZB_150811_133}")
				
			end
		end
		
		if nAllJadeExtend >= 0 then
			nAllJadeExtend = "+"..tostring(nAllJadeExtend)
		end
		local strAllExtend = "#cfff263Ngû Hành Nguyên Khí tång thêm: #H"..nAllJadeExtend.."%"
		SelfBaoJian_Tips_Sum:SetText(strAllExtend)
		
	
		local nEquipExtend_1 = DataPool:Lua_GetEquipZhiZunExtend(1)
		local nEquipExtend_2 = DataPool:Lua_GetEquipZhiZunExtend(2)
		
		local nEquipExtendLevel_1 = DataPool:Lua_GetEquipZhiZunExtendLevel(1)
		local nEquipExtendLevel_2 = DataPool:Lua_GetEquipZhiZunExtendLevel(2)
		
		local strEquipExtend =  "#cfff263Vß½ng Quy«n Thiên ÐÕo tång thêm: #H+"..tostring(nEquipExtend_1 + nEquipExtend_2).."%"
		SelfBaoJian_Tips_Bk6_Text:SetText(strEquipExtend)
		
		if nEquipExtendLevel_1 > 0 then
			local strEquipExtend_1 = "#cfff263Vß½ng Quy«n Thiên Phú ("..nEquipExtendLevel_1.." C¤p): #H+"..nEquipExtend_1.."%"
			SelfBaoJian_Tips_Bk6_Text1:SetText(strEquipExtend_1)
		else
			SelfBaoJian_Tips_Bk6_Text1:SetText("#{ZZZB_150811_287}")
		end
		
		if nEquipExtendLevel_2 > 0 then
			local strEquipExtend_2 = "#cfff263Thiên ÐÕo Chí Tôn ("..nEquipExtendLevel_2.." C¤p): #H+"..nEquipExtend_2.."%"	
			SelfBaoJian_Tips_Bk6_Text2:SetText(strEquipExtend_2)
		else
			SelfBaoJian_Tips_Bk6_Text2:SetText("#{ZZZB_150811_289}")
		end

	
	else
	
	
	
	end

end

function SelfBaoJian_Tips_Update_Other()
	if g_ElementsIndex >= 1 and g_ElementsIndex <= 5 then
		
		SelfBaoJian_Tips_Title:SetText(g_TitleName[ g_ElementsIndex ] )
		SelfBaoJian_Tips_Icon:SetProperty("Image" ,g_ElementsImage[ g_ElementsIndex ]  )
	
		local bElementsActive = DataPool:IsOtherFiveElements_ElementsActive( g_ElementsIndex - 1 )
		local bElementsType	= DataPool:GetOtherFiveElements_ElementsType( g_ElementsIndex - 1 )
		local bElementsLevel	= DataPool:GetOtherFiveElements_ElementsLevel( g_ElementsIndex - 1 )
		
		if bElementsLevel > 0 then
			local strElementsLevel = string.format( "#cfff263C¤p ngßng tø: %s", bElementsLevel)
			SelfBaoJian_Tips_Title1_Text:SetText(strElementsLevel)
			
			if g_ElementsIndex == 3 or g_ElementsIndex == 5 then
				
				local nElementsValue = DataPool:Lua_GetOtherFiveElementsValueWithEquipAndJade( g_ElementsIndex - 1 )
				
				local nValueText = "#cfff263Thuµc tính c½ bän: "..g_ElementsValueName[ g_ElementsIndex ][ 1 ].." +"..nElementsValue
				SelfBaoJian_Tips_Title1_Text1:SetText(nValueText)

			end
			
			if g_ElementsIndex == 1 or g_ElementsIndex == 2 or g_ElementsIndex == 4 then
				if g_ElementsValueName[ g_ElementsIndex ][ bElementsType ] ~= nil then
					
					local nElementsValue = DataPool:Lua_GetOtherFiveElementsValueWithEquipAndJade( g_ElementsIndex - 1 )
					
					local nValueText = "#cfff263Thuµc tính c½ bän: "..g_ElementsValueName[ g_ElementsIndex ][ bElementsType ].." +"..nElementsValue
					SelfBaoJian_Tips_Title1_Text1:SetText(nValueText)

				end
			end
	
		else
			local strElementsLevel = string.format( "#cfff263C¤p ngßng tø: %s", "#{ZZZB_150811_332}")
			SelfBaoJian_Tips_Title1_Text:SetText(strElementsLevel)
			SelfBaoJian_Tips_Title1_Text1:SetText("#{ZZZB_150811_300}")
		end
		
		
		local nAllJadeExtend = 0
		
		if bElementsActive == 1 then
			
			for i = 1 , 5 do
					
				local bJadeType = DataPool:GetOtherFiveElements_JadeType( g_ElementsIndex - 1  , i  - 1)
				
				g_JadeIconCtrl[ i ]:Hide()

				if bJadeType >= 0 and bJadeType <= 5 then
					g_JadeAnimateCtrl[ i ]:Show()
					g_JadeAnimateCtrl[ i ]:SetProperty("Animate" , g_JadeAnimate[ bJadeType ])
					
					local nExtendValue = GetFiveElements_JadeExtend( g_ElementsIndex - 1 ,  bJadeType)
					local strExtendValue = tostring(nExtendValue)
					if nExtendValue >= 0 then
						strExtendValue = "+"..strExtendValue
					end
					
					local jadeStr = g_JadeName[ bJadeType ]..strExtendValue.."%"
					g_JadeText[ i ]:SetText(jadeStr)
					
					nAllJadeExtend = nAllJadeExtend + nExtendValue
				end
		
			end
			
		else
			for i = 1 , 5 do
			
				g_JadeIconCtrl[ i ]:Show()
				g_JadeAnimateCtrl[ i ]:Hide()
				
				g_JadeText[ i ]:SetText("#{ZZZB_150811_133}")
				
			end
		end
		
		if nAllJadeExtend >= 0 then
			nAllJadeExtend = "+"..tostring(nAllJadeExtend)
		end
		local strAllExtend = "#cfff263Ngû Hành Nguyên Khí tång thêm: #H"..nAllJadeExtend.."%"
		SelfBaoJian_Tips_Sum:SetText(strAllExtend)
		
	
		local nEquipExtend_1 = DataPool:GetOtherEquipZhiZunExtend(1)
		local nEquipExtend_2 = DataPool:GetOtherEquipZhiZunExtend(2)
		
		local nEquipExtendLevel_1 = DataPool:GetOtherEquipZhiZunExtendLevel(1)
		local nEquipExtendLevel_2 = DataPool:GetOtherEquipZhiZunExtendLevel(2)
		
		local strEquipExtend =  string.format( "#cfff263Vß½ng Quy«n Thiên ÐÕo tång thêm: #H+%s%%", tostring(nEquipExtend_1 + nEquipExtend_2) )
		SelfBaoJian_Tips_Bk6_Text:SetText(strEquipExtend)
		
		if nEquipExtendLevel_1 > 0 then
			local strEquipExtend_1 =  string.format( "#cfff263Vß½ng Quy«n Thiên Phú (%s c¤p): #H+%s%%",  nEquipExtendLevel_1 , nEquipExtend_1)	
			SelfBaoJian_Tips_Bk6_Text1:SetText(strEquipExtend_1)
		else
			SelfBaoJian_Tips_Bk6_Text1:SetText("#{ZZZB_150811_287}")
		end
		
		if nEquipExtendLevel_2 > 0 then
			local strEquipExtend_2 =  string.format( "#cfff263Thiên ÐÕo Chí Tôn (%s c¤p): #H+%s%%", nEquipExtendLevel_2 , nEquipExtend_2)	
			SelfBaoJian_Tips_Bk6_Text2:SetText(strEquipExtend_2)
		else
			SelfBaoJian_Tips_Bk6_Text2:SetText("#{ZZZB_150811_289}")
		end

	
	else
	
	
	
	end

end


--tñ ðµng thiªt trí Tipsv¸ trí
function SelfBaoJian_Tips_AdjustPosition(SetX,SetY,SetWidth,SetHeight)
	
	local TipsWidth = SelfBaoJian_Tips_Frame:GetProperty("AbsoluteWidth")
	local TipsHeight = SelfBaoJian_Tips_Frame:GetProperty("AbsoluteHeight")
	local ScreenWidth ,ScreenHeight = GetCurClientSize()
	
	if(SetX + SetWidth + TipsWidth > ScreenWidth) then
		SelfBaoJian_Tips_Frame:SetProperty("AbsoluteXPosition",SetX - TipsWidth)
	else
		SelfBaoJian_Tips_Frame:SetProperty("AbsoluteXPosition",SetX + SetWidth)
	end
	
	if(SetY + SetHeight + TipsHeight > ScreenHeight) then
		SelfBaoJian_Tips_Frame:SetProperty("AbsoluteYPosition",SetY - TipsHeight)
	else
		SelfBaoJian_Tips_Frame:SetProperty("AbsoluteYPosition",SetY + SetHeight)
	end
	
end

local g_Agname_Frame_UnifiedPosition;
local g_Agname_MapIndex = {}	--1.title????2.?????
local g_Agname_LogicTypeTable = {}
local g_Agname_EffTbl_Str = {};
local g_Agname_EffTbl_Str_Odd = {};
local g_Agname_curselect = -1
local g_Agname_Curname = ""

local g_Agname_titleindex = 0
--YueLiµ„
local g_Agname_YueLi_Index = {};
local g_Agname_YueLi_Name = {};
local g_Agname_YueLi_Name_EffNum = 1;
local g_Agname_YueLi_curEffIndex = 1;
local g_Agname_Time =
{
	[1] = "Mµt",	[2] = "Hai",	[3] = "Ba",	[4] = "BØn",	[5] = "NÂm",	[6] = "S·u",	[7] = "Ng‡y",
}
local g_YuLi = 0;
local g_Agname_Image =
{
	[1] = "set:AgnameLayout image:AgnameLayout_Inuse",	--???
	[2] = "",	--???
	[3] = "set:AgnameLayout image:AgnameLayout_Notgain"	--???

}

local g_nCurSelectListIndex = 1	--???????? ??
local g_nCurSelectAllTileListIndex = 1
local g_TitleListImage = "Ach_AchIcon_Cup" --??? ???????????
local g_TitleListImageSet = "Ach" --??? ???????????
local g_TitleListTextImage = "ChenHao_X" --??? 
local g_TitleListTextImageSet = "CommonFrame37" --???
local g_TitleListTextImage_shuxing = "ChenHao_S" --?? ??? 
local g_TitleListTextImageSet_shuxing = "CommonFrame37" --?? ???
local g_TitleListTextImage_shuangxian = "ChenHao_Z" --?? ??? 
local g_TitleListTextImageSet_shuangxian = "CommonFrame37" --?? ??? 
function Agname_PreLoad()
	this:RegisterEvent("OPEN_AGNAME");
	this:RegisterEvent("CLOSE_AGNAME");
	-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	this:RegisterEvent("ADJEST_UI_POS")
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")	
	this:RegisterEvent("CHANGE_TITLE_STATUS")
end

function Agname_OnLoad()
	g_Agname_MapIndex = {}

  g_Agname_Frame_UnifiedPosition=AgnameFrame:GetProperty("UnifiedPosition");
end

-- OnEvent
function Agname_OnEvent(event)
	if ( event == "OPEN_AGNAME" ) then
		this:TogleShow();
		Agname_Init()
		Agname_UpdateFrame();


	end
	
	if ( event == "CLOSE_AGNAME" ) then
		Agname_CloseUI()
	end
	
		-- ”Œœ∑¥∞ø⁄≥ﬂ¥Á∑¢…˙¡À±‰ªØ
	if (event == "ADJEST_UI_POS" ) then
		Agname_Frame_On_ResetPos()
	-- ”Œœ∑∑÷±Ê¬ ∑¢…˙¡À±‰ªØ
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		Agname_Frame_On_ResetPos()
	elseif (event == "CHANGE_TITLE_STATUS") then
		if this:IsVisible() then
			Agname_SHOW_HIDE_Format()
			Agname_UpdateFrame()
		end
	elseif (event == "UI_COMMAND" and tonumber(arg0) == 220211121 ) then
		if this:IsVisible() then
			Agname_SHOW_HIDE_Format()
			Agname_UpdateFrame()
		end
	end
end



function Agname_Init()
	local Show_Hide = Lua_Get_IsShow_Hide_Flag()
	if Show_Hide == 1 then
		Agname_Shuxingchenghaoxianshi:SetCheck(0)	
		Agname_Button_Show:SetText("#{XCHXT_180124_12}") --????
	else
		Agname_Button_Show:SetText("#{XCHXT_180124_17}") --????
		Agname_Shuxingchenghaoxianshi:SetCheck(1)
	end
end

----------------------------------------------------------------------------------------
--
-- πÿ±†ΩÁ√Ê
--

function Agname_CloseUI()



end

function Agname_LeftLoad()

	--AgnameFrame_ListContent:Clear()
	--AgnameFrame_ListContent:Show()
	
	
	
	Agname_ListContent:ClearListBox()
	AgnameFrame_Text:Hide()
	g_Agname_Curname = ""
	local nAgnameNum = Player:GetAgnameNum();


		--“—”µ”–≥∆∫≈«∞≈≈œ‘ æ
		g_Agname_LogicTypeTable = {}
		local alltitlelist = {}
		local count = Player:GetAllTitlesNum();    --?????????
		local have_exp = DataPool:GetPlayerMission_DataRound(318)
		local index = 0
		local name = ""
		local valid = 1
		local titleindex = 0
		local curid = Player:GetCurTitleID()
		local curstr = Player:GetCurTitle()
		for i = 0 , count do
			local tableindex = index
			index,titleindex,logictype,level,bnew,name,_,_,_,_,property = Player:FeatchVaildTitle(index);
			
			if index < 0 then
			  break
			else
				-- if logictype > 0 then
				-- 	table.insert(g_Agname_LogicTypeTable[logictype],titleindex)
				-- end

				local bhave,bflag,strname,_,shorname = Player:HaveTitle(titleindex)
				local bwear = 0
				if bnew == 1 then
					if titleindex == curid then
						bwear = 1
					end
				else
					if bhave == 1 and bflag == 2 then
						if curstr == strname then	--????**,???????????????????
							bwear = 1
						end
						name = shorname
					end
					if bhave == 1 then
						if curstr == name then
							bwear = 1
						end
					end	
				end

				 if bwear == 1 then
					local szString  = PlayerPackage:Lua_GetTitleListElementByIndex(titleindex)
					g_YuLi = g_YuLi + szString
				 end
				
				alltitlelist[valid] = {["name"]=name,["titleindex"]=titleindex,["tableindex"]=tableindex,["bhave"]=bhave,["property"]=property,
															["logictype"]=logictype,["level"]=level,["bnew"]=bnew,["bwear"]=bwear}

				--Agname_InsertData(valid,name,titleindex,tableindex)
				valid = valid+1
			end
		end

		table.sort(alltitlelist,function(a,b)
			if a.bhave == b.bhave then

				if a.bwear == b.bwear then
					if a.logictype == b.logictype then
						if a.level == b.level then
							return a.tableindex < b.tableindex
						else
							return a.level < b.level
						end
					else
						return a.logictype < b.logictype
					end
				else
					return a.bwear > b.bwear
				end
			else	

				return a.bhave > b.bhave
			end
	
		end)


		local havetypelist = {}
		for i, v in ipairs(alltitlelist) do 
			Agname_InsertData(i,v)
			if v.bhave == 1  then	--?????????
				g_Agname_LogicTypeTable[v.logictype] = v.level
			end

		end
		AgnameFrame_Text:Hide()
		--AgnameFrame_ListContent:Show();

		

end

function AgnameFrame_ListContentItemClick(nType)
	local CurClickIndex = Agname_ListContent:GetFirstSelectItem()
	Agname_ShowTitle(CurClickIndex)	
	g_Agname_curselect = CurClickIndex	
end


function Agname_InsertData(index,info)
	if g_Agname_LogicTypeTable[info.logictype] and g_Agname_LogicTypeTable[info.logictype] > info.level then
		return
	end
	
	
	
	if info.bwear == 1 then
		Agname_ListContent:AddItem("#cFFF263"..info.name, index)
	elseif info.bhave == 1 then
		Agname_ListContent:AddItem("#cFFF263"..info.name, index)
	else
		Agname_ListContent:AddItem("#c959595"..info.name, index)
	end
	g_Agname_MapIndex[index] = {info.titleindex,info.tableindex};
end


function Agname_SetTitlePos()
	local nPosY = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteHeight"))
	local nPosX = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteWidth"))

	local FramH = tonumber(AgnameFrame_FenYeWindow1:GetProperty("AbsoluteHeight"))
	local FramW = tonumber(AgnameFrame_Prize1_Image:GetProperty("AbsoluteWidth"))	

	local fX = 0
	local fY = 0

	fX = math.floor(tonumber(FramW/2 - nPosX/2 ))	
	fY = math.floor(tonumber(fY+20 )	)

	AgnameFrame_PlayerTitle:SetProperty("AbsoluteXPosition", fX);	
	AgnameFrame_PlayerTitle:SetProperty("AbsoluteYPosition", fY);
end

function Agname_SetTitleanimatePos()
	fH = tonumber(AgnameFrame_TopTitleAnimate:GetProperty("AbsoluteHeight"))
	fW = tonumber(AgnameFrame_TopTitleAnimate:GetProperty("AbsoluteWidth"))	

		FramW = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteWidth"))
	nPosX = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteXPosition"))
	nPosY = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteYPosition"))

	fX = math.floor(tonumber( nPosX + (FramW  * 0.5) - (fW * 0.5)))	
	fY = math.floor(tonumber(nPosY - fH/4 ))

	AgnameFrame_TopTitleAnimate:SetProperty("AbsoluteXPosition", fX);	
	AgnameFrame_TopTitleAnimate:SetProperty("AbsoluteYPosition", fY);
end
function LuaGetproperty(name,property)
	g_Agname_EffTbl_Str = Split(property,"\n")
	local property1,property2 = "",""
	local Index = table.getn(g_Agname_EffTbl_Str)
	for i = 1,table.getn(g_Agname_EffTbl_Str) do
		if i == 1 or i == 3 or i == 5 then
			property1 = property1.."\n"..g_Agname_EffTbl_Str[i]
		end
		if i == 2 or i == 4 or i == 6 then
			property2 = property2.."\n"..g_Agname_EffTbl_Str[i]
		end
	end
	property1 = property1
	return property1,property2
end


function Agname_ShowTitle(nIndex)

	local Index,titleindex,logictype,level,bnew,name,desc,desc2,validtime,validtype,property = Player:FeatchVaildTitle(g_Agname_MapIndex[nIndex][2]);
	local szString  = PlayerPackage:Lua_GetTitleListElementByIndex(titleindex)
	--titleindex †‚∏ˆ «ID
	Agname_Info1_Yueli:SetText("#{CHYH_180523_39}"..szString)
	local sz_yueli = ScriptGlobal_Format("#{CHYH_180523_26}",szString)	
	Agname_Info2_Title:SetText(sz_yueli)
	--desc  « ªÒ»°∑Ω Ω
	--desc2  « ≥∆∫≈√Ë ˆ
	--validtime  ±º‰
	--property  Ù–‘º”≥…
	local bHave,bflag,strname,newdesc = Player:HaveTitle(titleindex)
	
	if bHave == 1 and bflag == 2  then
		name = strname
		if g_Agname_MapIndex[nIndex][1] < 1000 then
			desc = newdesc
		end

	end
	g_Agname_titleindex = titleindex
	local curid = Player:GetCurTitleID()
	if curid == titleindex then
		Agname_Yulanxianshi:SetText("Che d§u") --????
	else
		Agname_Yulanxianshi:SetText("Bi¨u hiÆn") --????
	end
	if bHave == 1 then
		Agname_Shuxingshiyong:Enable()
		Agname_Yulanxianshi:Enable()
	else
		Agname_Shuxingshiyong:Enable()
		Agname_Yulanxianshi:Enable()	
	end
	local have_exp = DataPool:GetPlayerMission_DataRound(318)
	if  have_exp == titleindex then
		Agname_Shuxingshiyong:SetText("H¸y bˆ") --????
	else
		Agname_Shuxingshiyong:SetText("Sÿ d¯ng") --????
	end
	local setvalidstr = ""
	local banimate = 0
	local animateindex = 0
	local boardindex = 0
	if bnew == 1 then
		banimate,animateindex,boardindex = Player:GetTitleAnimateInfo(g_Agname_MapIndex[nIndex][1])
	end
	if(name) then
		g_Agname_Curname = name
		local StrColorName = Player : GetSystemColorText(titleindex,name);		
		AgnameFrame_PlayerTitle:SetText(StrColorName)
		AgnameFrame_PlayerTitle:Show()
		AgnameFrame_LeftTitleAnimate:Hide()
		AgnameFrame_RightTitleAnimate:Hide()
		AgnameFrame_TopTitleAnimate:Hide()
		Agname_SetTitlePos()

		
		if banimate == 1 then
			--∂Øª≠µƒ«Èøˆ£®∂Øª≠ÃÊ¥˙¡À≥∆∫≈◊÷£©
			AgnameFrame_TopTitleAnimate:Show()
			local SizeX,SizeY,szName = Player:EnumFlashType(animateindex);

			AgnameFrame_TopTitleAnimate:SetProperty("AbsoluteSize", "w:"..SizeX.." ".."h:"..SizeY)	
			Agname_SetTitleanimatePos()
			AgnameFrame_TopTitleAnimate:SetProperty( "Animate", szName );			
			AgnameFrame_PlayerTitle:Hide()
		else
			if boardindex and boardindex > 0 then
				AgnameFrame_LeftTitleAnimate:Show()
				AgnameFrame_RightTitleAnimate:Show()

				local Leftname,Rightname,LeftSizeX,LeftSizeY,RightSizeX,RightSizeY,
				LeftOffsetX,LeftOffsetY,RightOffsetX,RightOffsetY = Player:EnumBoardType(boardindex);
				if Leftname then
					AgnameFrame_LeftTitleAnimate:SetProperty("AbsoluteSize", "w:"..LeftSizeX.." ".."h:"..LeftSizeY)
					AgnameFrame_RightTitleAnimate:SetProperty("AbsoluteSize", "w:"..RightSizeX.." ".."h:"..RightSizeY)
					AgnameFrame_LeftTitleAnimate:SetProperty("Animate", Leftname)
					AgnameFrame_RightTitleAnimate:SetProperty("Animate", Rightname)
					if(string.len(Leftname) == 0) then
						AgnameFrame_LeftTitleAnimate:Play(false)
					else
						AgnameFrame_LeftTitleAnimate:Play(true)
					end
					
					if(string.len(Rightname) == 0) then
						AgnameFrame_RightTitleAnimate:Play(false)
					else
						AgnameFrame_RightTitleAnimate:Play(true)
					end

					nPosX = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteXPosition"))
					nPosY = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteYPosition"))
					local nHeight = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteHeight"))
					local nWidth = tonumber(AgnameFrame_PlayerTitle:GetProperty("AbsoluteWidth"))
					
					--Left
					fX = 0
					fY = 0
					fX = math.floor(tonumber(fX + nPosX - LeftOffsetX ))
					fY = math.floor(tonumber(fY + nPosY + nHeight - LeftOffsetY))
					AgnameFrame_LeftTitleAnimate:SetProperty("AbsoluteXPosition", fX);	
					AgnameFrame_LeftTitleAnimate:SetProperty("AbsoluteYPosition", fY);

					--Right
					fX = 0
					fY = 0
					fX = math.floor(tonumber(fX + nPosX + nWidth - RightOffsetX ))
					fY = math.floor(tonumber(fY + nPosY + nHeight - RightOffsetY))
					AgnameFrame_RightTitleAnimate:SetProperty("AbsoluteXPosition", fX);	
					AgnameFrame_RightTitleAnimate:SetProperty("AbsoluteYPosition", fY);
					
					AgnameFrame_LeftTitleAnimate:Show()
					AgnameFrame_RightTitleAnimate:Show()
				end



			end
		end

		Agname_FinishCondition:SetText(desc2)
		Agname_Dachengtiaojian:SetText(desc)
		Agname_Info2_Title3:SetText(desc)

		if(bnew == 0) then
			if validtime < 0 then
				Agname_Info1_Youxiaoqi:SetText("#{CHYH_180523_41}")
			else
				if bHave == 1 then
					local disableDayTime = Player:GetTitleDisableTimeByTitleID(g_Agname_MapIndex[nIndex][1])
					if disableDayTime == 0 then
						disableDayTime =  1
					end
					Agname_Info1_Youxiaoqi:SetText(string.format("CÚn l’i %s Ng‡y",math.floor( disableDayTime ) ))
				else
					local nTemp= math.floor( validtime/24 )
					if nTemp <= 0 then
						nTemp = 1
					end
					Agname_Info1_Youxiaoqi:SetText( ScriptGlobal_Format("#{CHYH_180523_20}",nTemp))
				end

			end
			if(property and string.len(property) > 0 ) then
				local property1,property2 = LuaGetproperty(name,property)
				Agname_Chenhaoshuxing_Text:SetText(property1)
				Agname_Chenhaoshuxing_Text1:SetText(property2)
				Agname_Chenhaoshuxing_Text2:SetText("")
			else
				Agname_Chenhaoshuxing_Text:SetText("")
				Agname_Chenhaoshuxing_Text1:SetText("")
				Agname_Chenhaoshuxing_Text2:SetText("#{CHYH_180523_57}")
			end
		else

			if validtype > 0 then
				if validtype == 1 then
					if bHave == 1 then
						local disableDayTime = Player:GetTitleDisableTimeByTitleID(g_Agname_MapIndex[nIndex][1])
						if disableDayTime == 0 then
							disableDayTime =  1
						end
						Agname_Info1_Youxiaoqi:SetText(string.format("CÚn l’i %s Ng‡y",math.floor( disableDayTime ) ))
					else

						local nTemp= math.floor( validtime/24 )
						if nTemp <= 0 then
							nTemp = 1
						end
						Agname_Info1_Youxiaoqi:SetText( ScriptGlobal_Format("#{CHYH_180523_20}",nTemp))
					end

				elseif validtype == 2 then
					if bHave == 1 then
						local DifDay = DataPool:GetDifDayWithServerTime(validtime,2)
						if DifDay <= 0 then
							DifDay = 1
						end
						Agname_Info1_Youxiaoqi:SetText(string.format("CÚn l’i %s Ng‡y", DifDay))
					else
						local year = math.floor(validtime/10000)
						local month = math.floor(math.mod(validtime,10000)/100)
						local day = math.mod(validtime,100)
						local str = ScriptGlobal_Format("#{XCHXT_180428_34}",year,month,day)
						Agname_Info1_Youxiaoqi:SetText(str)
					end
				elseif validtype == 3 then
					if bHave == 1 then
						local nTrueTime = Player:GetTitleDisableTimeByTitleID(g_Agname_MapIndex[nIndex][1])
						if nTrueTime == 0 then
							nTrueTime = 1
						end
						Agname_Info1_Youxiaoqi:SetText( string.format("CÚn l’i %s Ng‡y", math.floor( nTrueTime )))

					else
						local str = ScriptGlobal_Format("#{XCHXT_180428_35}",g_Agname_Time[validtime])
						Agname_Info1_Youxiaoqi:SetText(str)
					end
				elseif validtype == 4 then

					if bHave == 1 then
						local nTrueTime = Player:GetTitleDisableTimeByTitleID(g_Agname_MapIndex[nIndex][1])
						if nTrueTime == 0 then
							nTrueTime = 1
						end
						Agname_Info1_Youxiaoqi:SetText( string.format("CÚn l’i %s Ng‡y", math.floor( nTrueTime )))
					else
						local str = ScriptGlobal_Format("#{XCHXT_180428_82}",g_Agname_Time[validtime])
						Agname_Info1_Youxiaoqi:SetText(str)
					end

				end
			else
				Agname_Info1_Youxiaoqi:SetText("#{CHYH_180523_41}")
			end
			
	
			if(property and string.len(property) > 0 ) then
				
				local property1,property2 = LuaGetproperty(name,property)
				Agname_Chenhaoshuxing_Text:SetText(property1)
				Agname_Chenhaoshuxing_Text1:SetText(property2)
				Agname_Chenhaoshuxing_Text2:SetText("")
			else
				Agname_Chenhaoshuxing_Text:SetText("")
				Agname_Chenhaoshuxing_Text1:SetText("")
				Agname_Chenhaoshuxing_Text2:SetText("#{CHYH_180523_57}")
			end
		end
	end


end


--œ‘ æÕº±Í
function Agname_ShowIcon()

	local nScriptYueLi = ScriptGlobal_Format("#{CHYH_180523_29}",g_YuLi)	
	Agname_Currently_Title7:SetText(nScriptYueLi)
	local nOldPoint = 0
	local eOldffect = ""
	local nNum = 36 --?????27?
	local i;
	g_Agname_YueLi_Name_EffNum = 1
	for i=0, nNum-1 do
		local nPoint, effect = Lua_GetYueliItem(i);
		g_Agname_YueLi_Index[g_Agname_YueLi_Name_EffNum] = nPoint
		g_Agname_YueLi_Name[g_Agname_YueLi_Name_EffNum] = effect
		g_Agname_YueLi_Name_EffNum = g_Agname_YueLi_Name_EffNum + 1
	end
	for i=0, nNum-1 do
		local nPoint, effect = Lua_GetYueliItem(i);
		if g_YuLi < nPoint then
			g_Agname_YueLi_curEffIndex = i + 1
			break
		end
		nOldPoint = nPoint
		eOldffect = effect
	end
	Agname_Yueli1_1:SetText(eOldffect)
	if g_Agname_YueLi_Name[g_Agname_YueLi_curEffIndex] then
		Agname_Yueli2_1:SetText(g_Agname_YueLi_Name[g_Agname_YueLi_curEffIndex] )
	end
	
	if g_Agname_YueLi_Index[g_Agname_YueLi_curEffIndex] then
		local str = string.format("#G%s#cfff263d§u ch§m l∏ch kÌch ho’t thuµc tÌnh",g_Agname_YueLi_Index[g_Agname_YueLi_curEffIndex])	
		Agname_Currently_Title9:SetText(str)
	end
end
function Agname_PageDown()
	if g_Agname_YueLi_curEffIndex > 1 then
		g_Agname_YueLi_curEffIndex = g_Agname_YueLi_curEffIndex - 1
	else
		return 
	end
	
	if g_Agname_YueLi_Name[g_Agname_YueLi_curEffIndex] then
		Agname_Yueli2_1:SetText(g_Agname_YueLi_Name[g_Agname_YueLi_curEffIndex] )
	end
		
	if g_Agname_YueLi_Index[g_Agname_YueLi_curEffIndex] then
		local str = string.format("#G%s#cfff263d§u ch§m l∏ch kÌch ho’t thuµc tÌnh",g_Agname_YueLi_Index[g_Agname_YueLi_curEffIndex])	
		Agname_Currently_Title9:SetText(str)
	end
end

function Agname_PageUp()
	if g_Agname_YueLi_curEffIndex < g_Agname_YueLi_Name_EffNum -1 then
		g_Agname_YueLi_curEffIndex = g_Agname_YueLi_curEffIndex + 1
	else
		return 
	end
	
	if g_Agname_YueLi_Name[g_Agname_YueLi_curEffIndex] then
		Agname_Yueli2_1:SetText(g_Agname_YueLi_Name[g_Agname_YueLi_curEffIndex] )
	end
		
	if g_Agname_YueLi_Index[g_Agname_YueLi_curEffIndex] then
		local str = string.format("#G%s#cfff263d§u ch§m l∏ch kÌch ho’t thuµc tÌnh",g_Agname_YueLi_Index[g_Agname_YueLi_curEffIndex])	
		Agname_Currently_Title9:SetText(str)
	end
end
--‘ƒ¿˙÷µƒ£∞Â≤È±Ì
function Lua_GetYueliItem(nIndex)
	nIndex = nIndex + 1
	local nPoint, effect = 0,""
	local nYueliAttrTab = {
	{10,19,45,26,45},
	{50,0,257,0,0},
	{100,48,1,0,0},
	{150,19,91,26,91},
	{200,0,516,0,0},
	{250,48,2,0,0},
	{300,19,182,26,182},
	{350,0,1033,0,0},
	{400,48,3,0,0},
	{450,19,182,26,182},
	{500,0,1033,0,0},
	{550,48,3,0,0},
	{600,19,182,26,182},
	{650,0,1033,0,0},
	{700,48,3,0,0},
	{750,19,182,26,182},
	{800,0,1033,0,0},
	{850,48,3,0,0},
	{900,19,182,26,182},
	{950,0,1033,0,0},
	{1000,48,3,0,0},
	{1050,19,182,26,182},
	{1100,0,1033,0,0},
	{1150,48,3,0,0},
	{1200,19,182,26,182},
	{1250,0,1033,0,0},
	{1300,48,3,0,0},
	{1350,19,182,26,182},
	{1400,0,1033,0,0},
	{1450,48,3,0,0},
	{1500,19,182,26,182},
	{1550,0,1033,0,0},
	{1600,48,3,0,0},
	{1650,19,182,26,182},
	{1700,0,1033,0,0},
	{1750,48,3,0,0},
	}
	local nAttrTable = {
	[0] = 0,  --???
	[19] = 0, --????
	[26] = 0, --????
	[48] = 0, --????
	}
	local nAttrTable_Self = {
	[0] = 0,  --???
	[19] = 0, --????
	[26] = 0, --????
	[48] = 0, --????
	}
	if nIndex > 36 then
		return 1750,"Error"
	end
	local nNowYueLi = g_YuLi; 
	if nIndex >= 1 then
		nPoint = nYueliAttrTab[nIndex][1]
		for i = 1,nIndex do
			if nYueliAttrTab[i][3] > 0 then
				nAttrTable[nYueliAttrTab[i][2]] = nAttrTable[nYueliAttrTab[i][2]] + nYueliAttrTab[i][3]
			end
			if nYueliAttrTab[i][5] > 0 then
				nAttrTable[nYueliAttrTab[i][4]] = nAttrTable[nYueliAttrTab[i][4]] + nYueliAttrTab[i][5]
			end
		end
	end
	--µ±«∞∏ˆ»Àµƒ‘ƒ¿˙
	local nLevel = 0
	local nMaxYueli = nYueliAttrTab[table.getn(nYueliAttrTab)][1]
	if nNowYueLi >= nMaxYueli then
		nNowYueLi = nMaxYueli
	else
		if nNowYueLi ~= 0 then
			for i = 1,table.getn(nYueliAttrTab) do
				if nYueliAttrTab[i][1] > nNowYueLi then
					nLevel = i - 1
					break
				end
			end
		end
	end
	for i = 1,nLevel do
		if nYueliAttrTab[i][3] > 0 then
			nAttrTable_Self[nYueliAttrTab[i][2]] = nAttrTable_Self[nYueliAttrTab[i][2]] + nYueliAttrTab[i][3]
		end
		if nYueliAttrTab[i][5] > 0 then
			nAttrTable_Self[nYueliAttrTab[i][4]] = nAttrTable_Self[nYueliAttrTab[i][4]] + nYueliAttrTab[i][5]
		end
	end
	--
	if nAttrTable[0] > 0 then
		if nAttrTable[0] > nAttrTable_Self[0] then
			effect = effect.."#G#{equip_attr_maxhp} +"..nAttrTable[0].."?\n"
		else
			effect = effect.."#cFFCC00#{equip_attr_maxhp} +"..nAttrTable[0].."\n"
		end
	end
	if nAttrTable[19] > 0 then
		if nAttrTable[19] > nAttrTable_Self[19] then
			effect = effect.."#G#{equip_attr_attack_p} +"..nAttrTable[19].."?\n"
		else
			effect = effect.."#cFFCC00#{equip_attr_attack_p} +"..nAttrTable[19].."\n"
		end
	end
	if nAttrTable[26] > 0 then
		if nAttrTable[26] > nAttrTable_Self[26] then
			effect = effect.."#G#{equip_attr_attack_m} +"..nAttrTable[26].."?\n"
		else
			effect = effect.."#cFFCC00#{equip_attr_attack_m} +"..nAttrTable[26].."\n"
		end
	end
	if nAttrTable[48] > 0 then
		if nAttrTable[48] > nAttrTable_Self[48] then
			effect = effect.."#G#{equip_attr_all} +"..nAttrTable[48].."?\n"
		else
			effect = effect.."#cFFCC00#{equip_attr_all} +"..nAttrTable[48].."\n"
		end
	end
	return nPoint, effect
end
function Agname_UpdateFrame()
	--«Âø†
	Agname_LeftLoad()




	Agname_Chenhaoshuxing_Text:SetText("")
	Agname_Chenhaoshuxing_Text1:SetText("")
	Agname_Chenhaoshuxing_Text2:SetText("")
	AgnameFrame_PlayerTitle:SetText("")
	Agname_ShowTitle(1)
	AgnameFrame_LeftTitleAnimate:Hide()
	Agname_Frame_FenYeWindow2:Hide()
	AgnameFrame_RightTitleAnimate:Hide()

end

function Agname_OnChoice(switch)
	if switch == 1 then
	
		Agname_Frame_FenYeWindow2:Hide()
		AgnameFrame_FenYeWindow1:Show()
	elseif switch == 2 then

		Agname_Frame_FenYeWindow2:Show()
		AgnameFrame_FenYeWindow1:Hide()
		Agname_ShowIcon()
	end
end
function Agname_TitlteInfoOnChoice(switch)

	if switch == 0 then
			
		
		Agname_Info1_Title:Hide()
	elseif switch == 1 then
	

		Agname_Info1_Title:SetText("")
		Agname_ShowAllAttr()
		Agname_Info1_Title:Show()
		Agname_Shuxing:SetCheck(1)
	end



end

function Agname_ShowAllAttr()
	local str = Player:calcAllEffectAgname()

	

end



function Agname_OnlyShowEffect_SetCheck()
	local nCheck = Lua_Get_IsShow_Hide_Flag()
	if nCheck == 1 then
		Lua_Set_IsShow_Hide_Flag(0)
		Agname_Shuxingchenghaoxianshi:SetCheck(1)	
	else
		Lua_Set_IsShow_Hide_Flag(1)
		Agname_Shuxingchenghaoxianshi:SetCheck(0)	
	end
end
function Agname_SetCheck()
	
	local nAgnameNum = Player:GetAgnameNum();
	-- if nAgnameNum <= 0 then
		-- PushDebugMessage("#H…–Œ¥”µ”–≥∆∫≈°£")
		-- return 
	-- end
	if g_Agname_curselect <= 0 then
		PushDebugMessage("#HXin trﬂæc lÒa ch˜n danh hiÆu sau, T·i ti™n h‡nh danh hiÆu ±i mæi.")
		return 
	end

	--¿œ±Ì ˝æ›√ª∑®¥¶¿Ì£¨÷ªƒ‹”√√˚◊÷¿¥±»Ωœ¡À
	local str = Player:GetCurTitle()
	if str and string.len(str)>0 and str == g_Agname_Curname then
		PushDebugMessage("#H–ang ∑ bi¨u hiÆn thÿ danh hiÆu.")
		return 
	end




	local Index,titleindex,logictype,level,bnew,name,desc,desc2,validtime,validtype,property = Player:FeatchVaildTitle(g_Agname_MapIndex[g_Agname_curselect][2]);
	local nIndex = Player:GetOwnerIndexByTitleID(g_Agname_MapIndex[g_Agname_curselect][1])
	-- if nIndex < 0 then
		-- PushDebugMessage("#H…–Œ¥ªÒµ√¥À≥∆∫≈°£")
		-- return 
	-- end
	-- Player:AskChangeCurrentAgname(nIndex);
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ZongMneg")
		Set_XSCRIPT_ScriptID(998633)
		Set_XSCRIPT_Parameter(0, 9)
		Set_XSCRIPT_Parameter(1, Index+1)
		Set_XSCRIPT_Parameter(2, titleindex)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
	--¿œ±Ìº”Ã· æÃ´ƒ—¡À£¨÷±Ω”‘⁄øÕªß∂ÀµØÃ· æ∞…
	if(string.len(g_Agname_Curname) > 0 ) then
		local str = ScriptGlobal_Format("#{XCHXT_180428_64}",g_Agname_Curname)
		PushDebugMessage(str)
	end
end
function Agname_Effect_SetCheck()
	if g_Agname_titleindex == 0 then
		return
	end
	local nPfand = 0
	local have_exp = DataPool:GetPlayerMission_DataRound(318)
	if have_exp == g_Agname_titleindex then
		nPfand = 1
	end
	Clear_XSCRIPT()
		Set_XSCRIPT_Function_Name("ZongMneg")
		Set_XSCRIPT_ScriptID(998633)
		Set_XSCRIPT_Parameter(0, 8)
		Set_XSCRIPT_Parameter(1, nPfand)
		Set_XSCRIPT_Parameter(2, g_Agname_titleindex)
		Set_XSCRIPT_ParamCount(3)
	Send_XSCRIPT()
end

function Agname_SHOW_HIDE_Format()
	-- local str = Player:GetCurTitle()
	-- if str and string.len(str) > 0 then
		-- local Show_Hide = Lua_Get_IsShow_Hide_Flag()
		-- if Show_Hide == 1 then
			-- Agname_Yulanxianshi:SetText("œ‘ æ") --œ‘ æ≥∆∫≈
		-- else
			-- Agname_Yulanxianshi:SetText("“˛≤ÿ") --“˛≤ÿ≥∆∫≈
		-- end
	-- else
		-- --PushDebugMessage("#{XCHXT_180124_15}")
	-- end
end

function Agname_ListContent_CoinAItem_Click(index)

	
end





function Agname_HideTitle_Clicked()

	Agname_Currently:SetText( "Trﬂæc m£t danh hiÆu:");
	Player:SetNullAgname();
end


--================================================
-- ª÷∏¥ΩÁ√Êµƒƒ¨»œœ‡∂‘Œª÷√
--================================================
function Agname_Frame_On_ResetPos()
	AgnameFrame:SetProperty("UnifiedPosition", g_Agname_Frame_UnifiedPosition);
end

function Agname_CloseUI()

	-- ¥Úø™ªÚ†ﬂπÿ±†≥∆∫≈ΩÁ√Ê



	this:Hide();
end


function Agname_Close()


	this:Hide();
end
--*********************
--chân nguyên bàn Tips
--*********************

local ZhenYuanSetTips_Text_Type=
{
	"#{ZYYH_120824_17}",	--??
	"#{ZYYH_120824_18}",	--???
	"#{ZYYH_120824_19}",	--??
	"#{ZYYH_120824_20}",	--??
	"#{ZYYH_120824_21}",	--?????
	"#{ZYYH_120824_22}",	--????
}

local ZhenYuanSetTips_Text_Qua=
{
	"#{ZYYH_120824_01}",	--#cfff263???6????????????
	"#{ZYYH_120824_02}",	--#cfff263???6????????????
	"#{ZYYH_120824_03}",	--#cfff263???6????????????
	"#{ZYYH_120824_04}",	--#cfff263???6????????????
	"#{ZYYH_120824_05}",	--#cfff263???6????????????
}

local ZhenYuanSetTips_Text_Satisfy=
{
	"#{ZYYH_120824_06}",	--#G????
	"#{ZYYH_120824_07}",	--#cff0000?????
}

local ZhenYuanSetTips_Text_Color=
{
	"#G",								--???
	"#ccccccc",						--???
}

local ZhenYuanSetTips_TxtTop={}
local ZhenYuanSetTips_TxtBottom={}

function ZhenYuanSetTips_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("ZHENYUAN_SET_MOUSEENTER");
	this:RegisterEvent("ZHENYUAN_SET_MOUSELEAVE");
end

function ZhenYuanSetTips_OnLoad()
	ZhenYuanSetTips_TxtTop=
	{
		{ZhenYuanSetTips_Up_TXT11,ZhenYuanSetTips_Up_TXT12,ZhenYuanSetTips_Up_TXT13},
		{ZhenYuanSetTips_Up_TXT21,ZhenYuanSetTips_Up_TXT22,ZhenYuanSetTips_Up_TXT23},
		{ZhenYuanSetTips_Up_TXT31,ZhenYuanSetTips_Up_TXT32,ZhenYuanSetTips_Up_TXT33},
		{ZhenYuanSetTips_Up_TXT41,ZhenYuanSetTips_Up_TXT42,ZhenYuanSetTips_Up_TXT43},
		{ZhenYuanSetTips_Up_TXT51,ZhenYuanSetTips_Up_TXT52,ZhenYuanSetTips_Up_TXT53},
	}
	
	ZhenYuanSetTips_TxtBottom=
	{
		{ZhenYuanSetTips_Down_TXT11, ZhenYuanSetTips_Down_TXT12, ZhenYuanSetTips_Down_TXT13},
		{ZhenYuanSetTips_Down_TXT21, ZhenYuanSetTips_Down_TXT22, ZhenYuanSetTips_Down_TXT23},
		{ZhenYuanSetTips_Down_TXT31, ZhenYuanSetTips_Down_TXT32, ZhenYuanSetTips_Down_TXT33},
		{ZhenYuanSetTips_Down_TXT41, ZhenYuanSetTips_Down_TXT42, ZhenYuanSetTips_Down_TXT43},
		{ZhenYuanSetTips_Down_TXT51, ZhenYuanSetTips_Down_TXT52, ZhenYuanSetTips_Down_TXT53},
	}
end

function ZhenYuanSetTips_OnEvent(event)
	local minlvl = tonumber(arg1)				--????
	local minqua = tonumber(arg2)			--????
	local TabIndex = tonumber(arg3)		--???ID
	local SetX = tonumber(arg4)				--?????
	local SetY = tonumber(arg5)
	local SetWidth = tonumber(arg6)		--?????
	local SetHeight = tonumber(arg7)
	
	if( event == "UI_COMMAND" and tonumber(arg0) == 2019040401 ) then
		local nType={}
		local nValue={}
		
		if(minqua == 0) then
			nType[1], nValue[1],nType[2], nValue[2],nType[3], nValue[3],nType[4], nValue[4],nType[5], nValue[5],nType[6], nValue[6],nType[7], nValue[7],nType[8], nValue[8],nType[9], nValue[9] = GetPneumaSet( TabIndex,3)
			ZhenYuanSetTips_TXT_Up:SetText(ZhenYuanSetTips_Text_Qua[3]..ZhenYuanSetTips_Text_Satisfy[2])
			
			local curIndex=1
			for i=1,9 do
				if(nType[i] ~= nil and nValue[i]~= nil and nType[i]>0 and nType[i]<7 and nValue[i]>0)  then
					ZhenYuanSetTips_TxtTop[curIndex][1]:SetText(ZhenYuanSetTips_Text_Color[2]..ZhenYuanSetTips_Text_Type[nType[i]])
					ZhenYuanSetTips_TxtTop[curIndex][2]:SetText(ZhenYuanSetTips_Text_Color[2].."+"..nValue[i])
					ZhenYuanSetTips_TxtTop[curIndex][3]:SetText(ZhenYuanSetTips_Text_Color[2]..string.format( "(chân nguyên th¤p nh¤t c¤p b§c Vi %s c¤p c§p ðã ngoài)", i))
					curIndex = curIndex +1
					if(curIndex>=6) then
						break
					end
				end
			end
			ZhenYuanSetTips_TXT_Down:Hide()
			ZhenYuanSetTips_Frame:SetProperty("AbsoluteHeight" , "146")
			ZhenYuanSetTips_AutoLocate(SetX,SetY,SetWidth,SetHeight)
			this:Show()
				
		elseif (minqua==5) then
			nType[1], nValue[1],nType[2], nValue[2],nType[3], nValue[3],nType[4], nValue[4],nType[5], nValue[5],nType[6], nValue[6],nType[7], nValue[7],nType[8], nValue[8],nType[9], nValue[9] = GetPneumaSet( TabIndex,5)
			ZhenYuanSetTips_TXT_Up:SetText(ZhenYuanSetTips_Text_Qua[5]..ZhenYuanSetTips_Text_Satisfy[1])
			
			local curIndex=1
			for i=1,9 do
				if(nType[i] ~= nil and nValue[i]~= nil and nType[i]>0 and nType[i]<7 and nValue[i]>0) then
					if(minlvl >= i) then
						ZhenYuanSetTips_TxtTop[curIndex][1]:SetText(ZhenYuanSetTips_Text_Color[1]..ZhenYuanSetTips_Text_Type[nType[i]])
						ZhenYuanSetTips_TxtTop[curIndex][2]:SetText(ZhenYuanSetTips_Text_Color[1].."+"..nValue[i])
						ZhenYuanSetTips_TxtTop[curIndex][3]:SetText(ZhenYuanSetTips_Text_Color[1]..string.format( "(chân nguyên th¤p nh¤t c¤p b§c Vi %s c¤p c§p ðã ngoài)", i))
					else
						ZhenYuanSetTips_TxtTop[curIndex][1]:SetText(ZhenYuanSetTips_Text_Color[2]..ZhenYuanSetTips_Text_Type[nType[i]])
						ZhenYuanSetTips_TxtTop[curIndex][2]:SetText(ZhenYuanSetTips_Text_Color[2].."+"..nValue[i])
						ZhenYuanSetTips_TxtTop[curIndex][3]:SetText(ZhenYuanSetTips_Text_Color[2]..string.format( "(chân nguyên th¤p nh¤t c¤p b§c Vi %s c¤p c§p ðã ngoài)", i))
					end
					curIndex = curIndex +1
					if(curIndex>=6) then
						break
					end
				end
			end
			ZhenYuanSetTips_TXT_Down:Hide()
			ZhenYuanSetTips_Frame:SetProperty("AbsoluteHeight" , "146")
			ZhenYuanSetTips_AutoLocate(SetX,SetY,SetWidth,SetHeight)
			this:Show()
				
		elseif(minqua==3 or minqua==4) then
			nType[1], nValue[1],nType[2], nValue[2],nType[3], nValue[3],nType[4], nValue[4],nType[5], nValue[5],nType[6], nValue[6],nType[7], nValue[7],nType[8], nValue[8],nType[9], nValue[9] = GetPneumaSet( TabIndex,minqua)
			if minqua==3 then
				ZhenYuanSetTips_TXT_Up:SetText(ZhenYuanSetTips_Text_Qua[3]..ZhenYuanSetTips_Text_Satisfy[1])
				ZhenYuanSetTips_TXT_Down:SetText(ZhenYuanSetTips_Text_Qua[4]..ZhenYuanSetTips_Text_Satisfy[2])
			else
				ZhenYuanSetTips_TXT_Up:SetText(ZhenYuanSetTips_Text_Qua[4]..ZhenYuanSetTips_Text_Satisfy[1])
				ZhenYuanSetTips_TXT_Down:SetText(ZhenYuanSetTips_Text_Qua[5]..ZhenYuanSetTips_Text_Satisfy[2])
			end
			local curIndex=1
			for i=1,9 do
				if(nType[i] ~= nil and nValue[i]~= nil and nType[i]>0 and nType[i]<7 and nValue[i]>0) then
					if(minlvl >= i) then
						ZhenYuanSetTips_TxtTop[curIndex][1]:SetText(ZhenYuanSetTips_Text_Color[1]..ZhenYuanSetTips_Text_Type[nType[i]])
						ZhenYuanSetTips_TxtTop[curIndex][2]:SetText(ZhenYuanSetTips_Text_Color[1].."+"..nValue[i])
						ZhenYuanSetTips_TxtTop[curIndex][3]:SetText(ZhenYuanSetTips_Text_Color[1]..string.format( "(chân nguyên th¤p nh¤t c¤p b§c Vi %s c¤p c§p ðã ngoài)", i))
					else
						ZhenYuanSetTips_TxtTop[curIndex][1]:SetText(ZhenYuanSetTips_Text_Color[2]..ZhenYuanSetTips_Text_Type[nType[i]])
						ZhenYuanSetTips_TxtTop[curIndex][2]:SetText(ZhenYuanSetTips_Text_Color[2].."+"..nValue[i])
						ZhenYuanSetTips_TxtTop[curIndex][3]:SetText(ZhenYuanSetTips_Text_Color[2]..string.format( "(chân nguyên th¤p nh¤t c¤p b§c Vi %s c¤p c§p ðã ngoài)", i))
					end
					curIndex = curIndex +1
					if(curIndex>=6) then
						break
					end
				end
			end	
			 nType[1], nValue[1],nType[2], nValue[2],nType[3], nValue[3],nType[4], nValue[4],nType[5], nValue[5],nType[6], nValue[6],nType[7], nValue[7],nType[8], nValue[8],nType[9], nValue[9] = GetPneumaSet( TabIndex,minqua+1)
			 curIndex=1
			for i=1,9 do
				if(nType[i] ~= nil and nValue[i]~= nil and nType[i]>0 and nType[i]<7 and nValue[i]>0) then
					ZhenYuanSetTips_TxtBottom[curIndex][1]:SetText(ZhenYuanSetTips_Text_Color[2]..ZhenYuanSetTips_Text_Type[nType[i]])
					ZhenYuanSetTips_TxtBottom[curIndex][2]:SetText(ZhenYuanSetTips_Text_Color[2].."+"..nValue[i])
					ZhenYuanSetTips_TxtBottom[curIndex][3]:SetText(ZhenYuanSetTips_Text_Color[2]..string.format( "(chân nguyên th¤p nh¤t c¤p b§c Vi %s c¤p c§p ðã ngoài)", i))
					curIndex = curIndex +1
					if(curIndex>=6) then
						break
					end
				end
			end
			ZhenYuanSetTips_Frame:SetProperty("AbsoluteHeight" , "289")
			ZhenYuanSetTips_AutoLocate(SetX,SetY,SetWidth,SetHeight)
			this:Show()
		else
			return
		end
		
	end
	if( event == "UI_COMMAND" and tonumber(arg0) == 2019040402 ) then
		--thanh Không li®t bi¬u
		for i=1,5 do
			for j=1,3 do
				ZhenYuanSetTips_TxtTop[i][j]:SetText(" ")
			end
		end
		for i=1,5 do
			for j=1,3 do
				ZhenYuanSetTips_TxtBottom[i][j]:SetText(" ")
			end
		end
		this:Hide()
	end
end

--tñ ðµng thiªt trí Tipsv¸ trí
function ZhenYuanSetTips_AutoLocate(SetX,SetY,SetWidth,SetHeight)
	local TipsWidth = ZhenYuanSetTips_Frame:GetProperty("AbsoluteWidth")
	local TipsHeight = ZhenYuanSetTips_Frame:GetProperty("AbsoluteHeight")
	local ScreenWidth ,ScreenHeight = GetCurClientSize()
	if(SetX + SetWidth + TipsWidth > ScreenWidth) then
		ZhenYuanSetTips_Frame:SetProperty("AbsoluteXPosition",SetX - TipsWidth)
	else
		ZhenYuanSetTips_Frame:SetProperty("AbsoluteXPosition",SetX + SetWidth)
	end
	if(SetY + SetHeight + TipsHeight > ScreenHeight) then
		ZhenYuanSetTips_Frame:SetProperty("AbsoluteYPosition",SetY - TipsHeight)
	else
		ZhenYuanSetTips_Frame:SetProperty("AbsoluteYPosition",SetY + SetHeight)
	end
end

function GetPneumaSet(TabIndex,nIndexType)
	local PneumaSet = {
		[1] = {"Khôn Ð¸a màu lam chân nguyên bàn thuµc tính",1,3,3,500,-1,-1,4,150,-1,-1,6,10,-1,-1,5,30,-1,-1,2,1000},
		[2] = {"Khôn Ð¸a màu tím chân nguyên bàn thuµc tính",1,4,3,800,-1,-1,4,240,-1,-1,6,30,-1,-1,5,50,-1,-1,2,3000},
		[3] = {"Khôn Ð¸a màu cam chân nguyên bàn thuµc tính",1,5,3,1000,-1,-1,4,300,-1,-1,6,60,-1,-1,5,80,-1,-1,2,5000},
		[4] = {"Ki«n màu xanh da tr¶i m¥u chân nguyên bàn thuµc tính",0,3,3,500,-1,-1,4,150,-1,-1,6,10,-1,-1,5,30,-1,-1,2,1000},
		[5] = {"Ki«n Thiên màu tím chân nguyên bàn thuµc tính",0,4,3,800,-1,-1,4,240,-1,-1,6,30,-1,-1,5,50,-1,-1,2,3000},
		[6] = {"Ki«n Thiên màu cam chân nguyên bàn thuµc tính",0,5,3,1000,-1,-1,4,300,-1,-1,6,60,-1,-1,5,80,-1,-1,2,5000},
	}
	for i = 1,6 do
		if PneumaSet[i][2] == TabIndex and PneumaSet[i][3] == nIndexType then
			return PneumaSet[i][4],PneumaSet[i][5],PneumaSet[i][6],PneumaSet[i][7],PneumaSet[i][8],PneumaSet[i][9],PneumaSet[i][10],PneumaSet[i][11],PneumaSet[i][12],PneumaSet[i][13],PneumaSet[i][14],PneumaSet[i][15],PneumaSet[i][16],PneumaSet[i][17],PneumaSet[i][18],PneumaSet[i][19],PneumaSet[i][20],PneumaSet[i][21]
		end
	end
end
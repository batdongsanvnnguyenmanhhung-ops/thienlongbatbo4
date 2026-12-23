--by lâu phùng  Q2178676823
--ch¾ dùng cho buôn bán
--kh±ng ki®n li®t bi¬u
local m_Controls = {} 				--????
local g_Frame_UnifiedPosition
local g_MultiIseUse_ScriptId = -1
local g_nItemBagPos = -1
local XZ = {} 
local XZZJ = {} 
local ZH = {} 
local g_ItemID = -1
local ZHXZ = 0
local g_max = 1 --??????
local defaultNum = "" --??????
local NumK = -1 -- ????? 
local lx = 0
local HQint = 0 
local YZM = "" 
function KJDL_PreLoad()

    this:RegisterEvent("UI_COMMAND")


end
function KJDL_XZ(arg) 

for i = 1,10 do 
if arg ~= i then 

XZ[i]:SetCheck(0)
 end 
end 
ZHXZ = arg
XZ[ZHXZ]:SetCheck(1)
end 
function KJDL_Showk()
local nSavenAccID,nSavenPassd = {} 
local nSavenAccID,nSavenPassd = KJDL_GetPassWord()
  if table.getn(nSavenAccID) == 0 then 
	 PushDebugMessage("TÕm vô bäo t°n tài khoän.")
	 if this:IsVisible() then 
	 KJDL_Close_Clicked()
	 end 
  return 
  end 
  local zhnum = tonumber(table.getn(nSavenAccID))
  if zhnum > 10 then 
  zhnum = 10 
  end  
  for i = 1,zhnum do 
  XZZJ[i] : Show()
  ZH[i] :SetText(""..nSavenAccID[i])
  end 
  if zhnum < 10 then 
    for i = zhnum+1 , 10 do 
	 XZZJ[i] : Hide()
	end 
  end 
  this:Show()
end 

function KJDL_GetPassWord()
        local file = io.open("./Plugin_SavePassWord.dll", "r")
		local nSavenAccID,nSavenPassd = {},{}
		local i = 1
		if file ~= nil then
            for l in file:lines() do
			    if l == nil then
				    break
				end
				local _,_,nID,nPass = string.find(l,"(.*)\t(.*)")
				nSavenAccID[i] = nID
				nSavenPassd[i] = nPass
				i = i + 1
			end
			file:close()
			return nSavenAccID,nSavenPassd
		end
	return nSavenAccID,nSavenPassd 
end

function KJDL_OnLoad()
 XZ = {} 
 XZZJ = {} 
 ZH = {} 
 XZ[1] = KJDL_XZ1
 XZ[2] = KJDL_XZ2
 XZ[3] = KJDL_XZ3
 XZ[4] = KJDL_XZ4
 XZ[5] = KJDL_XZ5
 XZ[6] = KJDL_XZ6
 XZ[7] = KJDL_XZ7
 XZ[8] = KJDL_XZ8
 XZ[9] = KJDL_XZ9
 XZ[10] = KJDL_XZ10
 XZZJ[1] = KJDL_KJ1
 XZZJ[2] = KJDL_KJ2
 XZZJ[3] = KJDL_KJ3
 XZZJ[4] = KJDL_KJ4
 XZZJ[5] = KJDL_KJ5
 XZZJ[6] = KJDL_KJ6
 XZZJ[7] = KJDL_KJ7
 XZZJ[8] = KJDL_KJ8
 XZZJ[9] = KJDL_KJ9
 XZZJ[10] = KJDL_KJ10
 ZH[1] = KJDL_ZH1
 ZH[2] = KJDL_ZH2
 ZH[3] = KJDL_ZH3
 ZH[4] = KJDL_ZH4
 ZH[5] = KJDL_ZH5
 ZH[6] = KJDL_ZH6
 ZH[7] = KJDL_ZH7
 ZH[8] = KJDL_ZH8
 ZH[9] = KJDL_ZH9
 ZH[10] = KJDL_ZH10
    m_Controls = 
    {
		m_Frame = KJDL_Frame,
	}
    
    g_Frame_UnifiedPosition=m_Controls.m_Frame:GetProperty("UnifiedPosition")

end

function KJDL_OnEvent(event)

    if ( event == "UI_COMMAND" and tonumber(arg0) == 2023122205 ) then
	  ZHXZ = 0 
	  for i = 1,10 do 
        XZ[i]:SetCheck(0)
	  end 
	  KJDL_Showk()
    end    

end

--===============================================
-- ResetPos()
--===============================================
function WuYiLianQi_Itemkp() 

end 

function KJDL_Frame_On_ResetPos()
    m_Controls.m_Frame:SetProperty("UnifiedPosition", g_Frame_UnifiedPosition)
end

--===============================================
-- Show()
--===============================================
function KJDL_Open(g_ItemID, g_ItemCount, g_max)

	local theAction1 = DataPool:CreateActionItemForShow(g_ItemID, 1)
	local g_ActionItemID = theAction1:GetID()
	if g_ActionItemID ~= 0 then
        KJDL_Item:SetActionItem(g_ActionItemID) --????
    end

	local g_ActionItemName = theAction1:GetName()
	
	KJDL_InputNum:SetProperty("DefaultEditBox", "True")
	KJDL_InputNum:SetSelected(0, -1)

	this:Show()
end

--===============================================
-- Max¤n phím ()
--===============================================
function KJDL_CalMax()
if NumK > 250 then 
Numk = 250 
end 
	KJDL_InputNum:SetText(NumK)
end

--===============================================
-- xác ð¸nh ¤n phím (H°i ði®u ð«u tñ hàm s¯)
--===============================================
function KJDL_BuyMulti_Clicked()
  if ZHXZ == 0 then 
  PushDebugMessage("Chßa lña ch÷n c¥n xóa bö tài khoän.")
  return
  end 
  
local nSavenAccID,nSavenPassd = {} 
local nSavenAccID,nSavenPassd = KJDL_GetPassWord()
PushEvent("UI_COMMAND",2023122306,nSavenAccID[ZHXZ],nSavenPassd[ZHXZ]);
this:Hide()
end
function KJDL_BuyMulti_Clicked2() 
  if ZHXZ == 0 then 
  PushDebugMessage("Chßa lña ch÷n c¥n xóa bö tài khoän.")
  return
  end 
local nSavenAccID = {} 
local nSavenAccID,MK = KJDL_GetPassWord()
local SCZH = nSavenAccID[ZHXZ]
        local ID,PassWord = LogOn_GetPassWord()		
		local nHave = 0

			for i = 1,table.getn(nSavenAccID) do
		    	if SCZH == nil then
				    break
				end
				if SCZH == nSavenAccID[i] then
				    nHave = i
				end
			end

		local nSvaeData = ""
		for i = 1,table.getn(nSavenAccID) do
		   if nHave ~= i then 
		    nSvaeData = nSvaeData..ID[i].."\t"..PassWord[i].."\n"
		   end 
		end
        local file = io.open("./Plugin_SavePassWord.dll", "wb")
		if file ~= nil and nSvaeData ~= ""then
		    file:write(nSvaeData);
			file:close();
		end
		for i = 1,10 do 
        XZ[i]:SetCheck(0)
        end
		ZHXZ = 0 
		KJDL_Showk()
		PushDebugMessage("M¡c nþ hào thành công xóa bö.")
end

--===============================================
-- Close()
--===============================================
function KJDL_Close_Clicked()
	
	this:Hide()
end

--===============================================
-- TextChanged()
--===============================================
function KJDL_TextChanged()
	local nString = KJDL_InputNum:GetText() -- ?????????? 
	defaultNum = nString
	
end
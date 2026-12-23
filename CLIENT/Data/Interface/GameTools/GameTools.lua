--siêu c¤p quän lý công nhân ðü v1
--tân tång gmt± ðµi ngß¶i ch½i khä m£t ð¯i m£t ðÕo cø cho vay tuyªt vû hai sØa 2021-9-4 19: 04: 08

local g_GameTools_Frame_UnifiedPosition;
local MenPaiId = -1
local TargetID = nil
local g_GameTools_ItemSearchResults = {}
local GameTools_ItemTypeId = 1
local gameToolsItemTypeList = {"Trang b¸", "Tài li®u", "Bäo thÕch"}
local menpaiNameList = {"Thiªu lâm","Minh giáo","Cái bang","Võ ðang","Nga mi","Tinh túc","Thiên long","Thiên s½n","Tiêu dao","Tñ do","Man ðà"}--,"Ác nhân c¯c","Mµ dung","Ðß¶ng môn","QuÖ c¯c","Ðào hoa ðäo","Tuy®t tình c¯c"
function GameTools_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("UPDATE_NOTIFY");
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	this:RegisterEvent( "HIDE_ON_SCENE_TRANSED" ); -- ????
	this:RegisterEvent("MAINTARGET_CHANGED")
end

function GameTools_OnLoad()
	g_GameTools_Frame_UnifiedPosition=GameTools_Frame:GetProperty("UnifiedPosition");
end

function GameTools_OnEvent(event)
	if(event == "UI_COMMAND" and tonumber(arg0) == 20200427) then
		
--sØa chæa ði¬m:
		local param1 = Get_XParam_INT(0)
				
		if param1 == 1 then
			GameTools_Init()
			GameTools_FenYe1:SetCheck(1)
			this:Show();
		-- elseif param1 == 0 then
			-- GameProduceLogin:OpenURL( "https://space.bilibili.com/3706957177293748?spm_id_from=333.33.0.0" )
		else
			GameTools_Init()
			GameTools_FenYe1:SetCheck(1)
			this:Show();
		end

	elseif ( event == "MAINTARGET_CHANGED" ) then
		TargetID = tonumber(arg0)
	elseif (event == "ADJEST_UI_POS" ) then
		GameTools_Frame_On_ResetPos()
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		GameTools_Frame_On_ResetPos()
	elseif (event == "HIDE_ON_SCENE_TRANSED" ) then
        this:Hide()	
	end
end

function GameTools_ListBox_Selected()
	local str
	str,MenPaiId = GameTools_menpaiEdix:GetCurrentSelect()
end

function GameTools_Init()
	GameTools_menpaiEdix:ResetList()
	for i = 1, table.getn(menpaiNameList) do
		GameTools_menpaiEdix:AddTextItem(menpaiNameList[i], i)
	end
-- m¾i b¡t ð¥u hoá v§t ph¦m loÕi hình li®t bi¬u
	GameTools_ItemTypeList:ResetList()
	for i = 1, table.getn(gameToolsItemTypeList) do
		GameTools_ItemTypeList:AddTextItem(gameToolsItemTypeList[i], i)
	end
	GameTools_ItemTypeId = 1
end

--nguyên bäo
function GameTools_yuanbao(index)--1?? 2??
    local nNum = GameTools_yuanbaoEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,1);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--v§t ph¦m trang b¸
function GameTools_item(index)--1?? 2??
    local nNum = GameTools_itemEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,2);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--kim t®
function GameTools_money(index)--1?? 2??
    local nNum = GameTools_moneyEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,3);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--buµc ð¸nh nguyên bäo
function GameTools_bindyuanbao(index)--1?? 2??
    local nNum = GameTools_bindyuanbaoEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,4);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--tâm pháp
function GameTools_xiongba(index)--1?? 2??
    local nNum = GameTools_xiongbaEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,5);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--t£ng ði¬m
function GameTools_hongli(index)--1?? 2??
    local nNum = GameTools_hongliEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,6);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--vai di­n c¤p b§c
function GameTools_level(index)--1?? 2??
    local nNum = GameTools_levelEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,7);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--c¡t môn phái
function GameTools_menpai(index) 
    if MenPaiId == - 1 then
	   PushDebugMessage("Xin lña ch÷n gia nh§p ðích môn phái")
	   TargetID = 0
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,8);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(MenPaiId));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	   
end

--c¤p ngß¶i ch½i cho vay ðÕo cø trang b¸ bytuyªt vû[bug-319] 2021-9-4 21: 45: 55
function GameTools_FaFang(index)
	if TargetID == nil then
		PushDebugMessage("Xin lña ch÷n cho vay trang b¸ ðích ngß¶i ch½i, nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
--v§t ph¦m id
    local nItem = GameTools_FaFang1Edix:GetText()
--cho vay s¯ lßþng
	local nNum = GameTools_FaFang2Edix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if nItem == nil then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,9); 				--nType 
		Set_XSCRIPT_Parameter(1,tonumber(nItem));	--arg2  ??ID
		Set_XSCRIPT_Parameter(2,tonumber(nNum));	--arg3  ????
		Set_XSCRIPT_Parameter(3,TargetID);		--isWho ??Guid
		Set_XSCRIPT_ParamCount(4);					--????
    Send_XSCRIPT();
end

--c¤p ngß¶i ch½i giao tØ
function GameTools_JiaoZi(index)
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
    local nNum = GameTools_JiaoZiEdix:GetText()
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,10);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--c¤p ngß¶i ch½i thi®n ác
function GameTools_JKL(index)
    local nNum = GameTools_JKLEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,11);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--c¤p ngß¶i ch½i môn c¯ng
function GameTools_MenGong(index)
    local nNum = GameTools_MenGongEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,12);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--c¤p ngß¶i ch½i giúp c¯ng
function GameTools_BangGong(index)
    local nNum = GameTools_BangGongEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,13);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--c¤p ngß¶i ch½i tu luy®n công lñc
function GameTools_GongLi(index)
    local nNum = GameTools_GongLiEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,14);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--c¤p ngß¶i ch½i sát khí
function GameTools_TiWu(index)
    local nNum = GameTools_TiWuEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,15);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--danh hi®u
function GameTools_JingCui(index)
    local nNum = GameTools_JingCuiEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,16);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--c¤p buff
function GameTools_ZhuangTai(index)
    local nNum = GameTools_ZhuangTaiEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,17);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(5);
    Send_XSCRIPT();
end

--c¤p cøc cßng
function GameTools_BaoBao(index)
    local nNum = GameTools_BaoBaoEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,18);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--kinh nghi®m
function GameTools_JingYan(index)
    local nNum = GameTools_JingYanEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,19);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--sÑc s¯ng
function GameTools_HuoLi(index)
    local nNum = GameTools_HuoLiEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,20);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--tinh lñc
function GameTools_JingLi(index)
    local nNum = GameTools_JingLiEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,21);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();
end

--truy«n t¯ng ðªn chï ð¸nh bän ð° id
function GameTools_DiTu(index)
    local nMap = GameTools_DiTu1Edix:GetText()
	local xPos = GameTools_DiTu2Edix:GetText()
	local yPos = GameTools_DiTu3Edix:GetText()
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	if nMap == nil then
		nMap = 99999
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,22);
		Set_XSCRIPT_Parameter(1,tonumber(nMap)); --??ID
		Set_XSCRIPT_Parameter(2,tonumber(xPos)); --X
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_Parameter(4,tonumber(yPos)); --Y
		Set_XSCRIPT_ParamCount(5);
    Send_XSCRIPT();
end

--c¤p hµi viên ði¬m
function GameTools_VIP(index)--1?? 2??
    local nNum = GameTools_VIPEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,23);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

--c¤p kÛ nång
function GameTools_NeiXi(index)--1?? 2??
    local nNum = GameTools_NeiXiEdix:GetText()
	if nNum == nil or nNum == "" then
		PushDebugMessage("Xin trß¾c ðßa vào s¯ li®u, tái ch¤p hành thao tác")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Nªu cho vay c¤p ngß¶i ch½i, xin trß¾c lña ch÷n ð¥u cüa h¡n gi¯ng!")
		TargetID = 0
	end
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("GMToolTypeOne");
		Set_XSCRIPT_ScriptID(666666);
		Set_XSCRIPT_Parameter(0,24);
		Set_XSCRIPT_Parameter(1,index);
		Set_XSCRIPT_Parameter(2,tonumber(nNum));
		Set_XSCRIPT_Parameter(3,TargetID);
		Set_XSCRIPT_ParamCount(4);
    Send_XSCRIPT();	
end

function GameTools_ItemSelectChanged()
end

function GameTools_Frame_On_ResetPos()
	GameTools_Frame:SetProperty("UnifiedPosition", g_GameTools_Frame_UnifiedPosition);
end

--tabm£t biên c¡t
function GameTools_ChangeTabIndex( nIndex )
 local nUI = 0
	if 1 == nIndex then
		-- nUI = 20200427
		return
	elseif 2 == nIndex then
		nUI = 202004272
	elseif 3 == nIndex then
		nUI = 202004273
	elseif 4 == nIndex then
		nUI = 202004274
	elseif 5 == nIndex then
		nUI = 202004275
	elseif 6 == nIndex then
		nUI = 202004276
	elseif 7 == nIndex then
		nUI = 316022021
	end
--sØa chæa ði¬m:
	if nUI ~= 0 and nUI ~= 316022021 then
		PushEvent("UI_COMMAND", nUI)
		this:Hide();
	elseif nUI == 316022021 then
		PushEvent("UI_COMMAND", nUI)
	end
	
end


-- ========== v§t ph¦m tìm tòi công nång ==========

function GameTools_ItemType_Selected()
	local str
	str, GameTools_ItemTypeId = GameTools_ItemTypeList:GetCurrentSelect()
end

function GameTools_FormatItemDisplay(itemName, itemId)
	local idStr = tostring(itemId)
	local padding = 8 - string.len(idStr)
	if padding < 1 then padding = 1 end
	local spaces = ""
	for i = 1, padding do spaces = spaces .. " " end
	return idStr .. spaces .. itemName
end

function GameTools_DoSearch()
	local searchText = GameTools_SearchEdit:GetText()
	if searchText == nil or searchText == "" then
		GameTools_SearchStatus:SetText("")
		PushDebugMessage("Xin ðßa vào tìm tòi nµi dung")
		return
	end
	GameTools_SearchItems(searchText)
end

function GameTools_SearchItems(searchText)
	g_GameTools_ItemSearchResults = {}
	GameTools_ItemList:ClearListBox()
	GameTools_ItemIcon:SetActionItem(-1)
	GameTools_ItemIdEdit:SetText("")
	GameTools_ItemCountEdit:SetText("1")
	GameTools_SearchStatus:SetText("Ðang · tìm tòi [" .. searchText .. "]...")

	local results = GameTools_SearchItemsInMemory(searchText, GameTools_ItemTypeId, 100)
	local resultCount = 0

	for i = 1, table.getn(results) do
		local item = results[i]
		table.insert(g_GameTools_ItemSearchResults, {id = item.id, name = item.name})
		local displayText = GameTools_FormatItemDisplay(item.name, item.id)
		GameTools_ItemList:AddItem(displayText, resultCount)
		resultCount = resultCount + 1
	end

	if resultCount == 0 then
		GameTools_ItemList:AddItem("Không tìm ðßþc xÑng ðôi ðích ðÕo cø", 0)
		GameTools_SearchStatus:SetText("Không tìm ðßþc xÑng ðôi ðích ðÕo cø")
	else
		GameTools_SearchStatus:SetText("Tìm ðßþc " .. resultCount .. "Cái xÑng ðôi ðích ðÕo cø")
	end
	return resultCount
end

function GameTools_ItemList_Selected()
	local itemIndex = GameTools_ItemList:GetFirstSelectItem()
	if itemIndex ~= nil and itemIndex >= 0 and itemIndex < table.getn(g_GameTools_ItemSearchResults) then
		local itemData = g_GameTools_ItemSearchResults[itemIndex + 1]
		if itemData ~= nil then
			local theAction = DataPool:CreateActionItemForShow(itemData.id, 1)
			if theAction:GetID() ~= 0 then
				GameTools_ItemIcon:SetActionItem(theAction:GetID())
			end
			GameTools_ItemIdEdit:SetText(tostring(itemData.id))
			GameTools_ItemCountEdit:SetText("1")
		end
	end
end

function GameTools_SendSelectedItem()
	local itemIdText = GameTools_ItemIdEdit:GetText()
	if itemIdText == nil or itemIdText == "" then
		PushDebugMessage("Xin trß¾c lña ch÷n mµt cái v§t ph¦m")
		return
	end
	local itemId = tonumber(itemIdText)
	if itemId == nil or itemId <= 0 then
		PushDebugMessage("V§t ph¦m idkhông có hi®u quä")
		return
	end
	local countText = GameTools_ItemCountEdit:GetText()
	if countText == nil or countText == "" then
		PushDebugMessage("Xin ðßa vào v§t ph¦m s¯ lßþng")
		return
	end
	local itemCount = tonumber(countText)
	if itemCount == nil or itemCount <= 0 then
		PushDebugMessage("Xin ðßa vào hæu hi®u ðích s¯ lßþng")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu ngß¶i ch½i")
		TargetID = 0
	end
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("GMToolTypeOne")
	Set_XSCRIPT_ScriptID(666666)
	Set_XSCRIPT_Parameter(0, 9)
	Set_XSCRIPT_Parameter(1, tonumber(itemId))
	Set_XSCRIPT_Parameter(2, tonumber(itemCount))
	Set_XSCRIPT_Parameter(3, TargetID)
	Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

function GameTools_RecallLastItem()
	local itemIdText = GameTools_ItemIdEdit:GetText()
	if itemIdText == nil or itemIdText == "" then
		PushDebugMessage("Xin trß¾c lña ch÷n mµt cái v§t ph¦m")
		return
	end
	local itemId = tonumber(itemIdText)
	if itemId == nil or itemId <= 0 then
		PushDebugMessage("V§t ph¦m idkhông có hi®u quä")
		return
	end
	local countText = GameTools_ItemCountEdit:GetText()
	if countText == nil or countText == "" then
		PushDebugMessage("Xin ðßa vào v§t ph¦m s¯ lßþng")
		return
	end
	local itemCount = tonumber(countText)
	if itemCount == nil or itemCount <= 0 then
		PushDebugMessage("Xin ðßa vào hæu hi®u ðích s¯ lßþng")
		return
	end
	if TargetID == nil then
		PushDebugMessage("Xin trß¾c lña ch÷n møc tiêu ngß¶i ch½i")
		TargetID = 0
	end
	Clear_XSCRIPT()
	Set_XSCRIPT_Function_Name("GMToolTypeOne")
	Set_XSCRIPT_ScriptID(666666)
	Set_XSCRIPT_Parameter(0, 25)
	Set_XSCRIPT_Parameter(1, tonumber(itemId))
	Set_XSCRIPT_Parameter(2, tonumber(itemCount))
	Set_XSCRIPT_Parameter(3, TargetID)
	Set_XSCRIPT_ParamCount(4)
	Send_XSCRIPT()
end

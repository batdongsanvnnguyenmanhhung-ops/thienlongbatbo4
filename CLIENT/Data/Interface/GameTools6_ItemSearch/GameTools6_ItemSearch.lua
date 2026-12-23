--trò ch½i quän lý công nhân ðü v§t ph¦m tìm tòi
--by.Fjqh For Entertainment or Communication Only
local GameTools6_ItemSearch_Item,GameTools6_ItemSearch_Count = {},{};
local g_UIPos;

-- toàn cøc hoãn t°n: Chï ð÷c mµt l¥n vån ki®n
local g_ItemSearch_All = nil      -- ????
local g_PetSearch_All  = nil      -- ??

--===============================================
-- OnLoad()
--===============================================
function GameTools6_ItemSearch_PreLoad()
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("PLAYER_LEAVE_WORLD")
	this:RegisterEvent("UI_COMMAND");
end

--===============================================
-- OnLoad()
--===============================================
function GameTools6_ItemSearch_OnLoad()
	g_UIPos = GameTools6_ItemSearch_Frame : GetProperty("UnifiedPosition")
end

--===============================================
-- OnEvent()
--===============================================
function GameTools6_ItemSearch_OnEvent(event)
	if ( event == "UI_COMMAND" ) then
		if arg0 == "707022022" then
			local nXp = Get_XParam_INT(0)
			local nYp = Get_XParam_INT(1)
			if nXp ~= nil and nYp ~= nil then
				GameTools6_ItemSearch_Frame:SetProperty("AbsoluteXPosition",tonumber(nXp))
				GameTools6_ItemSearch_Frame:SetProperty("AbsoluteYPosition",tonumber(nYp))
			end
			GameTools6_ItemSearch_Show();
		end
	elseif( event == "PLAYER_LEAVE_WORLD" ) then
		this:Hide();
	elseif (event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" ) then
		GameTools6_ItemSearch_Frame:SetProperty("UnifiedPosition", g_UIPos);
	end
end

--===============================================
--m£t biên m¾i b¡t ð¥u hoá
--===============================================
function GameTools6_ItemSearch_Show()
	this:Show()
	GameTools6_ItemSearch_Cancel_Clicked()
	GameTools6_ItemSearch_List:AddItem("#wxin trß¾c ðßa vào#gðÕo cø tên#who£c#gid#wtiªn hành tìm tòi", 0);
	
--cam ch¸u lña ch÷n tìm tòi v§t ph¦m
	GameTools6_ItemSearch_SelectPet:SetCheck(0)
	GameTools6_ItemSearch_electWuPing:SetCheck(1)
end

--===============================================
--hüy bö
--===============================================
function GameTools6_ItemSearch_Cancel_Clicked()
	GameTools6_ItemSearch_Item,GameTools6_ItemSearch_Count = {},{};
	GameTools6_ItemSearch_Act:SetActionItem(-1);
	GameTools6_ItemSearch_List:ClearListBox();
end

--===============================================
--b¡t ð¥u tìm tòi
--===============================================
function GameTools6_ItemSearch_OK_Clicked()
	local str1 = GameTools6_ItemSearch_Text2:GetText();
	if str1 == "" then
		PushDebugMessage("Tìm tòi nµi dung vi không. Xin ðßa vào ðÕo cø ðích tên ho£c idm· ra thüy tìm tòi.")
		return
	end
	GameTools6_ItemSearch_Act:SetActionItem(-1);
	
--thÑ nh¤t ði phóng nêu lên
	local str2 = string.format("#wðã tìm tòi [#g%s#w], xin lña ch÷n kªt quä l¤y tñ ðµng bö thêm vào:",str1);
	GameTools6_ItemSearch_List:ClearListBox();
	GameTools6_ItemSearch_List:AddItem(str2, 0);
	
-- ð¸nh nghîa l¾n nh¤t bi¬u hi®n s¯ lßþng
	local maxDisplayCount = 1000

--j2 ðÕo cø tên
--j3 ðÕo cø id
--j4 ch°ng s¯ lßþng
	local int1 = 0;
	local all
	
--ki¬m tra ðan ch÷n khuông trÕng thái hay không lña ch÷n trân thú tìm tòi
	local WuPingStr = "..\\Bin\\Config\\ItemSearch.txt" 
	local CheckZhuangTai = GameTools6_ItemSearch_SelectPet:GetCheck()
	if CheckZhuangTai == 1 then
        WuPingStr = "..\\Bin\\Config\\PetSearch.txt"
-- sØ døng hoãn t°n: G_petsearch_all
        if not g_PetSearch_All then
            local op = io.open(WuPingStr, "r");
            if op then
                g_PetSearch_All = op:read("*a");
                op:close();
            end
			PushDebugMessage("L¥n ð¥u tiên thêm täi trân thú txts¯ li®u thành công")
        end
        all = g_PetSearch_All
    else
-- sØ døng hoãn t°n: G_itemsearch_all
        if not g_ItemSearch_All then
            local op = io.open(WuPingStr, "r");
            if op then
                g_ItemSearch_All = op:read("*a");
                op:close();
            end
			PushDebugMessage("L¥n ð¥u tiên thêm täi v§t ph¦m txts¯ li®u thành công")
        end
        all = g_ItemSearch_All
    end
	
	if all and all ~= "" then
		local F1,F2,F3 = 1,1,1
		local F4,F5
		local J1,J2,J3,J4
		while F1 and int1 < maxDisplayCount do
			F1,F2 = string.find(all,str1,F3,true);
			if F1 and F2 then
				F4 = string.find(all,"\n",F2,true);
				if F4 then
					F3 = F4 + 1;
					while F1 > 1 do
						F1 = F1 - 1;
						F5 = string.byte(all,F1);
						if F5 == 10 then
							J1 = string.sub(all,F1 + 1,F4 - 1);
							F1 = 0;
							break
						end
					end
					if F1 == 1 then
						J1 = string.sub(all,F1,F4 - 1);
					end
					if F1 == 0 or F1 == 1 then
						F4 = string.find(J1,"\t",1,true);
						if F4 then
							J2 = string.sub(J1,1,F4 - 1);
							F5 = F4 + 1;
							F4 = string.find(J1,"\t",F5,true);
							if F4 then
								J3 = string.sub(J1,F5,F4 - 1);
								F5 = F4 + 1;
								J4 = string.sub(J1,F5,-1);
								int1 = int1 + 1;
								GameTools6_ItemSearch_Item[int1] = J3;
								GameTools6_ItemSearch_Count[int1] = J4;
----------------------thanh thän Ñng v¾i không cách--------------------------
-- møc tiêu chi«u dài vi 20 cái tñ phù
								local targetLength = 20
								local space = " "
-- tính toán c¥n tång thêm ðích không cách s±
								local numSpaces = targetLength - string.len(J2)
								if numSpaces < 1 then
									numSpaces = 1  -- ?????????????
								end
-- xây dñng không cách tñ phù xuyªn
								local spaces = space:rep(numSpaces)
----------------------thanh thän Ñng v¾i không cách--------------------------
-- str2 = string. Format("#r%s #gch°ng s¯ lßþng: %s", j2, j4);
								if CheckZhuangTai == 1 then
									str2 = string.format("#r%s%s#gmang theo c¤p b§c: %s", J2, spaces, J4)
								else
									str2 = string.format("#r%s%s#gch°ng s¯ lßþng: %s", J2, spaces, J4)
								end
								GameTools6_ItemSearch_List : AddItem(str2, int1);
								
							end
						end
					else
						F1 = nil;
					end
				else
					F1 = nil;
				end
			end
		end
	end
-- ki¬m tra hay không vßþt qua l¾n nh¤t s¯ lßþng hÕn chª cûng nêu lên
    if int1 >= maxDisplayCount then
        local warningMessage = "#rCänh cáo: S¯ li®u lßþng quá l¾n, xin viªt canh k¬ lÕi ðích tìm tòi m¤u ch¯t t×."
        GameTools6_ItemSearch_List:AddItem(warningMessage, 0)
    end
end

function GameTools6_ItemSearch_Select_Clicked(Index)
	if Index == 1 then
		GameTools6_ItemSearch_electWuPing:SetCheck(1)
		GameTools6_ItemSearch_SelectPet:SetCheck(0)
		GameTools6_ItemSearch_lvwEquipTitle:RemoveColumnByPos(0)
		GameTools6_ItemSearch_lvwEquipTitle:RemoveColumnByPos(0)
		GameTools6_ItemSearch_lvwEquipTitle:AddColumn( "ÐÕo cø tên", 0, 0.5 );
		GameTools6_ItemSearch_lvwEquipTitle:AddColumn( "Ch°ng s¯ lßþng", 1, 0.5 );
	elseif Index == 2 then
		GameTools6_ItemSearch_electWuPing:SetCheck(0)
		GameTools6_ItemSearch_SelectPet:SetCheck(1)
		GameTools6_ItemSearch_lvwEquipTitle:RemoveColumnByPos(0)
		GameTools6_ItemSearch_lvwEquipTitle:RemoveColumnByPos(0)
		GameTools6_ItemSearch_lvwEquipTitle:AddColumn( "Trân thú tên", 0, 0.5 );
		GameTools6_ItemSearch_lvwEquipTitle:AddColumn( "Mang theo c¤p b§c", 1, 0.5 );
	end
end
--===============================================
--lña ch÷n li®t bi¬u hÕng møc
--===============================================
function GameTools6_ItemSearch_List_Selected()
	local Getid = function (ID)
		local Int1 = -1;
		local Lsid = GemCarve:UpdateProductAction(ID);
		if Lsid and Lsid:GetID() ~= 0 then
			Int1 = Lsid:GetID();
		end
		return Int1;
	end
	local int1 = GameTools6_ItemSearch_List : GetFirstSelectItem();
	if int1 > 0 then
		local Act = Getid(tonumber(GameTools6_ItemSearch_Item[int1]))
		GameTools6_ItemSearch_Act:SetActionItem(Act);
		if GameTools6_ItemSearch_Count[int1] ~= "1" then
			GameTools6_ItemSearch_Act:SetProperty("CornerChar","BotRight "..tostring(GameTools6_ItemSearch_Count[int1]));
		else
			GameTools6_ItemSearch_Act:SetProperty("CornerChar","BotRight ");
		end
		if GameTools6_ItemSearch_SelectPet:GetCheck() == 1 then
			PushEvent("UI_COMMAND",707022021,881122334,tostring(GameTools6_ItemSearch_Item[int1]));
		else
			PushEvent("UI_COMMAND",707022021,707022021,tostring(GameTools6_ItemSearch_Item[int1]),tostring(GameTools6_ItemSearch_Count[int1]));
		end
	end
end

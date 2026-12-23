
--Gm Tool Tìm kiªm v§t ph¦m
--by.Fjqh For Entertainment or Communication Only
local FjqhGmToolSoSo_Item,FjqhGmToolSoSo_Count = {},{};
local FjqhUIPos0;
--===============================================
-- OnLoad()
--===============================================
function FjqhGmToolSoSo_PreLoad()
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
	this:RegisterEvent("PLAYER_LEAVE_WORLD")
	this:RegisterEvent("UI_COMMAND");
end
function FjqhGmToolSoSo_OnLoad()
	FjqhUIPos0 = FjqhGmToolSoSo_Frame : GetProperty("UnifiedPosition")
end
--===============================================
-- OnEvent()
--===============================================
function FjqhGmToolSoSo_OnEvent(event)
	if ( event == "UI_COMMAND" ) then
		if arg0 == "707022022" then
			FjqhGmToolSoSo_Show();
		end
	elseif( event == "PLAYER_LEAVE_WORLD" ) then
		this:Hide();
	elseif (event == "ADJEST_UI_POS" or event == "VIEW_RESOLUTION_CHANGED" ) then
		FjqhGmToolSoSo_Frame:SetProperty("UnifiedPosition", FjqhUIPos0);
	end
end
function FjqhGmToolSoSo_Cancel_Clicked()
	FjqhGmToolSoSo_Item,FjqhGmToolSoSo_Count = {},{};
	FjqhGmToolSoSo_Act:SetActionItem(-1);
	FjqhGmToolSoSo_List:ClearListBox();
end
function FjqhGmToolSoSo_Show()
	this:Show()
	FjqhGmToolSoSo_Cancel_Clicked()
	FjqhGmToolSoSo_List : AddItem("#WXin hãy tìm kiªm nµi dung trß¾c", 0);
end
function FjqhGmToolSoSo_OK_Clicked()
	local str1 = FjqhGmToolSoSo_Text2:GetText();
	if str1 == "" then
		PushDebugMessage("Chßa nh§p nµi dung tìm kiªm")
		return
	end
	FjqhGmToolSoSo_Act:SetActionItem(-1);
	local str2 = string.format("#WKªt quä tìm kiªm [#G%s#W]: Ch÷n kªt quä s¨ tñ ðµng ði«n ð¥y",str1);
	FjqhGmToolSoSo_List:ClearListBox();
	FjqhGmToolSoSo_List : AddItem(str2, 0);
	local int1 = 0;
	local all
	local op = io.open("..\\Bin\\Plugin_GameSearch.dll","r");
	if op then
		all = op:read("*a");
		op:close();
	end
	if all and all ~= "" then
		local F1,F2,F3 = 1,1,1
		local F4,F5
		local J1,J2,J3,J4
		while F1 do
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
								FjqhGmToolSoSo_Item[int1] = J3;
								FjqhGmToolSoSo_Count[int1] = J4;
								str2 = string.format("#R%s #GS¯ lßþng cµng d°n: %s",J2,J4);
								FjqhGmToolSoSo_List : AddItem(str2, int1);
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
end
function FjqhGmToolSoSo_List_Selected()
	local Getid = function (ID)
		local Int1 = -1;
		local Lsid = GemCarve:UpdateProductAction(ID);
		if Lsid and Lsid:GetID() ~= 0 then
			Int1 = Lsid:GetID();
		end
		return Int1;
	end
	local int1 = FjqhGmToolSoSo_List : GetFirstSelectItem();
	if int1 > 0 then
		local Act = Getid(tonumber(FjqhGmToolSoSo_Item[int1]))
		FjqhGmToolSoSo_Act:SetActionItem(Act);
		if FjqhGmToolSoSo_Count[int1] ~= "1" then
			FjqhGmToolSoSo_Act:SetProperty("CornerChar","BotRight "..tostring(FjqhGmToolSoSo_Count[int1]));
		else
			FjqhGmToolSoSo_Act:SetProperty("CornerChar","BotRight ");
		end
		PushEvent("UI_COMMAND",707022021,707022021,tostring(FjqhGmToolSoSo_Item[int1]),tostring(FjqhGmToolSoSo_Count[int1]));
	end
end

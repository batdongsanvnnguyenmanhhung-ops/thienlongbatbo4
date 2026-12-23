local g_uitype = 1;
local g_serverScriptId = 311111;
local g_serverNpcId = -1;
local g_clientNpcId = -1;
local g_selidx = -1;						-- ???????
local g_seledidx =-1;                   --  ||-__-?????????????????????UPDATE_PET_PAGE??????????????
                                        --        nhßng là xem xét trân thú l¾n d¥n kª tiªp còn c¥n sØ døng này tin tÑc
local g_selidx_jns = -1;				-- ??????????????????????
local	g_selidx_ynd = -1;				-- ??????????????????????

--b·i vì · doth¶i ði¬m ngÕnh chï ð¸nh action buttonidlà 1, cho nên không th¬ thông qua cái kia idðªn xác ð¸nh v§t ph¦m hay không phóng t¾i m£t trên
--cho nên Vi t×ng c¥n v§t ph¦m m£t biên gia tång mµt cái cùng loÕi duyên niên ðan thñc hi®n phß½ng thÑc
local g_selidx_lsd = -1; --???
local g_selidx_zxd = -1; --???
local g_selidx_htjz = -1; --????

local g_stduySkill = false;			-- ????????
local MAX_OBJ_DISTANCE = 3.0;
local g_DefaultTxt = "Ðßa ðÕo cø c¥n dùng vào ô ðÕo cø.";
local g_tlvcostmoney = {};
local g_tbabaymoney = {};
local g_petSkillStudyMoreMoney = 990000

local PETSKILLSTUDY_ACCBTN = {};
local FUNCTION_ACCNAME = {};

local UITYPE_LIANSHOUDAN = 800107
local UITYPE_ZHUANXINGDAN = 800108
local CurUIType = -1       --800107???????

local g_PetSkillStudy_Frame_UnifiedPosition;

function PetSkillStudy_PreLoad()
	this:RegisterEvent("UI_COMMAND");
	this:RegisterEvent("UPDATE_PETSKILLSTUDY");
	this:RegisterEvent("REPLY_MISSION_PET");
	this:RegisterEvent("UPDATE_PET_PAGE");
	this:RegisterEvent("DELETE_PET");
	this:RegisterEvent("OBJECT_CARED_EVENT");	
--	this:RegisterEvent("CONFIRM_PETSKILLSTUDY");				-- nên sñ ki®n ·  MessageBox_Self m£t biên trung  PET_SKILL_STUDY_CONFIRM sñ ki®n trung gây ra
	this:RegisterEvent("ADJEST_UI_POS")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED")
end

function PetSkillStudy_OnLoad()
	PETSKILLSTUDY_ACCBTN[1] = {PetSkillStudy_Skill1, "", -1, ""}; --{ActionButton??,?????,???,?????}
	--PETSKILLSTUDY_ACCBTN[2] = {PetSkillStudy_Skill2, "", -1, ""};
	--PETSKILLSTUDY_ACCBTN[3] = {PetSkillStudy_Skill3, "", -1, ""};
	
	--"S"		KÛ nång thß H÷c
	--"R"		Còn ð°ng
	--"A"		S¯ng lâu kéo dài
	--"L"   	Luy®n Thú Ðan
	FUNCTION_ACCNAME = {"S", "R", "A"};
	g_tlvcostmoney = {
		[5]=1000,
		[15]=3000,
		[25]=5000,
		[35]=7000,
		[45]=9000,
		[55]=11000,
		[65]=13000,
		[75]=15000,
		[85]=17000,
		[95]=19000,
		[105]=21000,
	};
	g_tbabaymoney = {
		[5]=5000,
		[15]=6000,
		[20]=7000,
		[25]=7000,
		[35]=10000,
		[45]=15000,
		[55]=25000,
		[65]=40000,
		[75]=55000,
		[85]=70000,
		[95]=85000,
		[105]=100000,
	};
	
	g_PetSkillStudy_Frame_UnifiedPosition=PetSkillStudy_Frame:GetProperty("UnifiedPosition");
	
end

function PetSkillStudy_OnEvent(event)
	
	--ði«u chïnh thØ dùng: Ðóng d¤u ði¬m ðánh kh±ng ki®n sau ðã phát sinh chuy®n ki®n
	--AxTrace( 6, 0, event )
	--PushDebugMessage(event);
	
	if ( event == "UI_COMMAND" ) then
		PetSkillStudy_OnUICommand(arg0);
	elseif( event == "UPDATE_PETSKILLSTUDY" and this:IsVisible()) then
		PetSkillStudy_Update(arg0, arg1);
	elseif ( event == "REPLY_MISSION_PET" and this:IsVisible() ) then
		PetSkillStudy_Selected(tonumber(arg0));
	elseif ( event == "UPDATE_PET_PAGE" and this:IsVisible() ) then
		-- Keep the selected growth-preview object alive while pet attributes refresh.
		if g_uitype == 6 and g_selidx >= 0 and g_selidx < Pet:GetPet_Count() then return end

		PetSkillStudy_Show();
		g_seledidx = g_selidx;
		if( g_selidx ~= -1 )then
			Pet:SetPetLocation(g_selidx,-1);
		end
		g_selidx = -1;
	elseif ( event == "DELETE_PET" and this:IsVisible() ) then
		PetSkillStudy_Hide();
	elseif ( event == "OBJECT_CARED_EVENT") then
		PetSkillStudy_CareEventHandle(arg0,arg1,arg2);
--	SØ døng Tân trân thú H÷c kÛ nång m£t biên, thØ m£t biên không h« hß·ng Ñng H÷c xác nh§n tin tÑc
--	elseif ( event == "CONFIRM_PETSKILLSTUDY") then
--		PetSkillStudy_ConfirmPetSkillStudy()

	elseif (event == "ADJEST_UI_POS" ) then
		PetSkillStudy_Frame_On_ResetPos()
		
	elseif (event == "VIEW_RESOLUTION_CHANGED") then
		PetSkillStudy_Frame_On_ResetPos()
		
	end
end

function PetSkillStudy_OnUICommand(arg0)
	local op = tonumber(arg0);
	CurUIType = -1
	
	PetSkillStudy_Skill1:Show();--[tx47256]default behavor: itembox show	
	--ði«u chïnh thØ dùng, phán ðoán ¤n ngß¶i nào công nång
	--PushDebugMessage(op);
	
	--trân thú kÛ nång H÷c, còn ð°ng, kéo dài s¯ng lâu, thu¥n dßÞng xài chung cùng cái m£t biên
	if( op == 3 ) then
		g_serverNpcId = Get_XParam_INT(0);
		g_clientNpcId = Target:GetServerId2ClientId(g_serverNpcId);
		--AxTrace(0,0,"PetSkillStudy_OnUICommand g_clientNpcId:"..tostring(g_clientNpcId));
		this:CareObject(g_clientNpcId, 1, "PetSkillStudy");
		g_uitype = Get_XParam_INT(1);
		if( g_selidx ~= -1 )then
			Pet:SetPetLocation(g_selidx,-1);
		end
		g_selidx = -1;
		PetSkillStudy_Hide();							--?????????????????????????????????
		PetSkillStudy_Show();		
	
	--trân thú ti¬n ði¬m	
	elseif( op == UITYPE_LIANSHOUDAN ) then
		g_serverNpcId = Get_XParam_INT(0);
		g_clientNpcId = Target:GetServerId2ClientId(g_serverNpcId);
		this:CareObject(g_clientNpcId, 1, "PetSkillStudy");
		CurUIType = op
		g_uitype = -1
		
		Variable:SetVariable("PetStudyType", tostring(g_uitype), 1)--[tx46111]
		PetSkillStudy_ShowReset()
		if( g_selidx ~= -1 )then
			Pet:SetPetLocation(g_selidx,-1);
		end
		--tÕ ½n ?  47505 begin
		g_selidx = -1;
		--tÕ ½n ?  47505 end
		
	--elseif( op == UITYPE_ZHUANXINGDAN ) then
	--	g_serverNpcId = Get_XParam_INT(0);
	--	g_clientNpcId = Target:GetServerId2ClientId(g_serverNpcId);
	--	this:CareObject(g_clientNpcId, 1, "PetSkillStudy");
	--	CurUIType = UITYPE_ZHUANXINGDAN
	--	g_uitype = -1
	--	PetSkillStudy_ShowZhuanxingdan()
				
	elseif( op == 4 and 4 == g_uitype) then
		local needMoney = Get_XParam_INT(0);
		--AxTrace(0,0,"needMoney:"..tostring(needMoney));
		PetSkillStudy_Money:SetProperty("MoneyNumber", tostring(needMoney));
		PetSkillStudy_Accept:Enable();
	  PetSkillStudy_Skill1:Hide();	--[tx47256]				
	elseif( op == 4 and 6 == g_uitype) then
		local strRate = Get_XParam_STR(1);
		local sRate = nil;
		--AxTrace(0,0,"PetSkillStudy_OnUICommand "..tostring(strRate));
		if(nil == strRate) then
			strRate = "rat=1.0";
		end
		_,_,sRate = string.find(strRate, "rat=(%d+)");
		PetSkillStudy_ShowPetGrow(tonumber(sRate));
	end
end

function PetSkillStudy_ShowReset()  --??????
	--kh±ng ki®n rõ ràng thao tác
	
	AxTrace( 1, 0, "PetSkillStudy_ShowReset" )
	
	PetSkillStudy_PetModel:SetFakeObject( "" );
	PetSkillStudy_Unlock();
	for i=1,1 do
			PETSKILLSTUDY_ACCBTN[i][1]: SetPushed(0);
			PETSKILLSTUDY_ACCBTN[i][1]: SetActionItem(-1);

			PETSKILLSTUDY_ACCBTN[i][2] = "";
			PETSKILLSTUDY_ACCBTN[i][3] = -1;
	end
	
	PetSkillStudy_SkillType_Text:SetText("#gFF0FA0trân thú ti¬n ði¬m");
	PetSkillStudy_SkillType_Text:Show();
	PetSkillStudy_Accept:SetText("Xác nh§n");
	PetSkillStudy_Accept:Enable();

	PetSkillStudy_Money:SetProperty("MoneyNumber", "");
	PetSkillStudy_Money:Hide()
	PetSkillStudy_Static3:SetText("Không c¥n tiêu hao ti«n tài")
	--PetSkillStudy_Money:Show();
	--PetSkillStudy_Static3: SetText(" c¥n ti«n tài");
	PetSkillStudy_MultiIMEEditBox:Hide();
	PetSkillStudy_Text1:SetText(g_DefaultTxt);
	PetSkillStudy_Text1:Show();
	
	PetSkillStudy_SetButtonAccName_Reset()
	this:Show();
	Pet:ShowPetList(1);
end
function PetSkillStudy_SetButtonAccName_Reset()  --??????
	PETSKILLSTUDY_ACCBTN[1][1]:SetProperty("DragAcceptName", "T"..(1).."L" );
end

function PetSkillStudy_ShowZhuanxingdan() --?????
	--kh±ng ki®n rõ ràng thao tác
	PetSkillStudy_PetModel:SetFakeObject( "" );
	PetSkillStudy_Unlock();
	for i=1,1 do
			PETSKILLSTUDY_ACCBTN[i][1]: SetPushed(0);
			PETSKILLSTUDY_ACCBTN[i][1]: SetActionItem(-1);

			PETSKILLSTUDY_ACCBTN[i][2] = "";
			PETSKILLSTUDY_ACCBTN[i][3] = -1;
	end
	
	PetSkillStudy_SkillType_Text:SetText("#gFF0FA0còn ð°ng ðan");
	PetSkillStudy_SkillType_Text:Show();
	PetSkillStudy_Accept:SetText("Xác nh§n");
	PetSkillStudy_Accept:Enable();

	PetSkillStudy_Money:SetProperty("MoneyNumber", "");
	PetSkillStudy_Money:Hide()
	PetSkillStudy_Static3:SetText("")
	--PetSkillStudy_Money:Show();
	--PetSkillStudy_Static3: SetText(" c¥n ti«n tài");
	PetSkillStudy_MultiIMEEditBox:Hide();
	PetSkillStudy_Text1:SetText(g_DefaultTxt);
	PetSkillStudy_Text1:Show();
	
	PetSkillStudy_SetButtonAccName_Zhuanxingdan()
	this:Show();
	Pet:ShowPetList(1);
end
function PetSkillStudy_SetButtonAccName_Zhuanxingdan()  
	PETSKILLSTUDY_ACCBTN[1][1]:SetProperty("DragAcceptName", "T"..(1).."Z" );
end



function PetSkillStudy_Show()
	--local nPetCount = Pet : GetPet_Count();
	--local szPetName;
	
	--AxTrace( 1, 0, "PetSkillStudy_Show" )
	--PushDebugMessage ("PetSkillStudy_Show")
	
	--kh±ng ki®n rõ ràng thao tác
	--PetSkillStudy_PetList : ClearListBox();
	--nªu không phäi m¾i v×a h÷c hoàn kÛ nång, rõ ràng cØa s± trung trân thú c§p tß½ng quan tin tÑc (trân thú kÛ nång H÷c sau không rõ tr×)
	if (g_stduySkill == false) then
		PetSkillStudy_PetModel:SetFakeObject( "" );
		PetSkillStudy_Unlock();
		for i=1,1 do
			PETSKILLSTUDY_ACCBTN[i][1]: SetPushed(0);
			PETSKILLSTUDY_ACCBTN[i][1]: SetActionItem(-1);

			PETSKILLSTUDY_ACCBTN[i][2] = "";
			PETSKILLSTUDY_ACCBTN[i][3] = -1;
		end

		Pet:ClosePetSkillStudyMsgBox()
	end
	
	--nh§n ðßþc toàn bµ trân thú li®t bi¬u
	--for	i=1, nPetCount do
	--	szPetName = Pet : GetPetList_Appoint(i-1);
	--	PetSkillStudy_PetList : AddItem(szPetName, i-1);
	--end
	
	--cam ch¸u giúp ngß¶i ch½i lña ch÷n thÑ nh¤t con trân thú
	--if(0 ~= nPetCount) then
	--	Pet:SetSkillStudyModel(0);
	--	PetSkillStudy_PetList:SetItemSelectByItemID(0);
	--	PetSkillStudy_PetModel:SetFakeObject( "My_PetStudySkill" );
	--end
	
	Variable:SetVariable("PetStudyType", tostring(g_uitype), 1)
	
--	If(1 == g_uitype) then -- bình thß¶ng kÛ nång H÷c
--		PetSkillStudy_SkillType_Text: SetText("#gFF0FA0bình thß¶ng kÛ nång H÷c");
--		PetSkillStudy_SkillType_Text:Show();
--		PetSkillStudy_Accept: SetText("H÷c");
--		PetSkillStudy_Accept:Enable();
--		
--		PetSkillStudy_Money:SetProperty("MoneyNumber", "");
--		PetSkillStudy_Money:Show();
--		PetSkillStudy_Static3:SetText("#{INTERFACE_XML_789}");
--		PetSkillStudy_MultiIMEEditBox:Hide();
--		PetSkillStudy_Text1:SetText(g_DefaultTxt);
--		PetSkillStudy_Text1:Show();
--		PetSkillStudy_SetButtonAccName();
		
	if(2 == g_uitype) then	--??
		--PetSkillStudy_SkillType_Text: SetText("#gFF0FA0còn ð°ng ðan");
		--PetSkillStudy_SkillType_Text:Show();
		--PetSkillStudy_Accept: SetText("xác nh§n");
		--PetSkillStudy_Accept:Enable();

		--PetSkillStudy_Money:SetProperty("MoneyNumber", "");
		--PetSkillStudy_Money:Show();
		--PetSkillStudy_Static3:SetText("#{INTERFACE_XML_789}");
		--PetSkillStudy_MultiIMEEditBox:Hide();
		--PetSkillStudy_Text1:SetText(g_DefaultTxt);
		--PetSkillStudy_Text1:Show();
		--PetSkillStudy_SetButtonAccName();
		
	elseif(3 == g_uitype) then --????
		PetSkillStudy_SkillType_Text:SetText("#gFF0FA0kéo dài s¯ng lâu");
		PetSkillStudy_SkillType_Text:Show();
		PetSkillStudy_Accept:SetText("Xác nh§n");
		PetSkillStudy_Accept:Enable();
		
		PetSkillStudy_Money:Hide();
		PetSkillStudy_Static3:SetText("Không c¥n tiêu hao ti«n tài");
		PetSkillStudy_MultiIMEEditBox:Hide();
		PetSkillStudy_Text1:SetText(g_DefaultTxt);
		PetSkillStudy_Text1:Show();
		PetSkillStudy_SetButtonAccName();
		
	elseif(4 == g_uitype) then --????
		PetSkillStudy_SkillType_Text:SetText("#gFF0FA0thu¥n dßÞng phí");
		PetSkillStudy_SkillType_Text:Show();
		PetSkillStudy_Accept:SetText("Thu¥n dßÞng");
		PetSkillStudy_Accept:Disable();
		PetSkillStudy_Money:SetProperty("MoneyNumber", "");
		PetSkillStudy_Money:Show();
		PetSkillStudy_Static3:SetText("#{INTERFACE_XML_789}");
		PetSkillStudy_MultiIMEEditBox:Hide();
		PetSkillStudy_Text1:Hide();
		PetSkillStudy_Skill1:Hide();	--[tx47256]
--		if( 0 ~= nPetCount ) then
--			PetSkillStudy_AskMoney(0);
--		end

	elseif(6 == g_uitype) then --???????
		PetSkillStudy_SkillType_Text:SetText("#gFF0FA0l¾n d¥n tu¥n tra");
		PetSkillStudy_SkillType_Text:Show();
		PetSkillStudy_Accept:SetText("Tu¥n tra");
		PetSkillStudy_Accept:Disable();

		PetSkillStudy_Money:SetProperty("MoneyNumber", "0");
		PetSkillStudy_Money:Show();
		PetSkillStudy_Static3:SetText("#{INTERFACE_XML_789}");
		PetSkillStudy_MultiIMEEditBox:Hide();
		PetSkillStudy_Text1:SetText("Xem trß·ng thành Trân Thú"); -- zchw
		PetSkillStudy_Text1:Show();
		PetSkillStudy_Skill1:Hide();	--[tx47256]
		
	elseif(7 == g_uitype) then --??????
		PetSkillStudy_SkillType_Text:SetText("#gFF0FA0trân thú danh hi®u lînh");
		PetSkillStudy_SkillType_Text:Show();
		PetSkillStudy_Accept:SetText("Xác nh§n");
		PetSkillStudy_Accept:Enable();
		PetSkillStudy_Money:Hide();
		PetSkillStudy_Static3:SetText("Không c¥n tiêu hao ti«n tài");
		PetSkillStudy_MultiIMEEditBox:Hide();
		PetSkillStudy_Text1:SetText("Xin lña ch÷n c¥n lînh danh hi®u trân thú.");
		PetSkillStudy_Text1:Show();
		PetSkillStudy_Skill1:Hide();	--[tx47256]			
	end
	
	if CurUIType == UITYPE_LIANSHOUDAN then
		PetSkillStudy_ShowReset()
	end
	
	--trân thú kÛ nång H÷c H÷c hoàn sau, xóa bö ðÕo cø lan trung kÛ nång thß
--	if (1 == g_uitype) then
--		g_selidx_jns = -1;				--tr¸ li®u Vi chßa lña ch÷n ðÕo cø lan trung kÛ nång thß (con nh¢m vào trân thú kÛ nång H÷c)
		--PushDebugMessage ("kÛ nång thß ðã xóa bö. ")
--	end
	
	--trân thú kéo dài s¯ng lâu sau, xóa bö ðÕo cø lan trung duyên niên ðan
	if (3 == g_uitype) then
		g_selidx_ynd = -1;
		--PushDebugMessage ("duyên niên ðan ðã xóa bö. ")
	end	
	if (CurUIType == UITYPE_LIANSHOUDAN) then
		g_selidx_lsd = -1;
		--PushDebugMessage ("Luy®n Thú Ðan ðã xóa bö. ")
	end	
	--if (3 == g_uitype) then
		--g_selidx_zxd = -1;
		--PushDebugMessage ("Chuy¬n Tính Ðan ðã xóa bö. ")
	--end	
	--if (2 == g_uitype) then
	--	g_selidx_htjz = -1;
		--PushDebugMessage ("còn ð°ng quy¬n trøc ðã xóa bö. ")
	--end

	this:Show();
	Pet:ShowPetList(1);		-- ??????
end

function PetSkillStudy_SetButtonAccName()
	if(nil == FUNCTION_ACCNAME[g_uitype]) then
		for i=1,1 do
				PETSKILLSTUDY_ACCBTN[i][1]:SetProperty("DragAcceptName", "T"..i);
		end
	else
		for i=1,1 do
				PETSKILLSTUDY_ACCBTN[i][1]:SetProperty("DragAcceptName", "T"..i..FUNCTION_ACCNAME[g_uitype]);
		end
	end
end

function PetSkillStudy_Test()
	g_uitype = g_uitype + 1;
	if( g_uitype > 6 ) then
		g_uitype = 1;
	end
	PetSkillStudy_Show();
end

--lña ch÷n khác nhau trân thú khi, thiªt trí khác nhau trân thú mô hình
function PetSkillStudy_Selected(selidx)
	if not selidx or selidx < 0 or selidx >= Pet:GetPet_Count() then return end
	--local selidx = PetSkillStudy_PetList:GetFirstSelectItem();
	
	--PushDebugMessage (selidx);
	
	if( -1 == selidx ) then
		return;
	end
	
	--trân thú ðã b¸ cái khác m£t biên lña ch÷n
	if (Pet:GetPetLocation(selidx) ~= -1) then
		return;
	end

	if 2 == g_uitype or CurUIType == UITYPE_ZHUANXINGDAN or CurUIType == UITYPE_LIANSHOUDAN then	--????????
		if PlayerPackage:IsPetLock(selidx) == 1 then
			PushDebugMessage("Ðã thêm khóa v¾i Trân Thú")
			return
		end
	end	
		
	--zchw
	if g_uitype == 2 then
		if Pet:IsPetHaveEquip(selidx) == 1 then
				PushDebugMessage("#{ZSZB_090211_18}")
				return
		end
	end

	PetSkillStudy_PetModel:SetFakeObject("");
	Pet:SetSkillStudyModel(selidx);
	PetSkillStudy_PetModel:SetFakeObject( "My_PetStudySkill" );

	--trân thú ðánh kÛ nång thß. . . .
	--nªu trß¾c m£t thß cùng süng ð«u ch÷n t¯t l¡m. . . . T¡c tính toán hay không là khai Tân thü ðµng kÛ nång cách. . . . Nªu là t¡c nhi«u l¤y ti«n. . . .
--	if( 1 == g_uitype and g_sleidx ~= selidx) then
--		if Pet:CheckPetSkillStudyMoreMoneyMode( selidx, PETSKILLSTUDY_ACCBTN[1][3] ) == 1 then
--			PetSkillStudy_Money:SetProperty( "MoneyNumber", g_petSkillStudyMoreMoney );
--		else
--			local ptlv = Pet:GetTakeLevel(selidx);
--			local ptM = PetSkillStudy_GetTakeLevelCostMoney(ptlv);
--			PetSkillStudy_Money:SetProperty("MoneyNumber", tostring(ptM));
--		end
--	end
	
	if( 2 == g_uitype and g_sleidx ~= selidx) then
		local ptlv = Pet:GetTakeLevel(selidx);
		
		local saidx = -1;
		for i=1,1 do
			if(PETSKILLSTUDY_ACCBTN[i][1]:GetProperty("Checked") == "True") then
				saidx = i;
				break;
			end
		end
		
		local itemId = -1;
		if saidx ~= -1 then
			local bagIndex = PETSKILLSTUDY_ACCBTN[saidx][3];
			itemId = PlayerPackage:GetItemTableIndex(bagIndex);
		end
		
		local ptM = PetSkillStudy_GetTakeBabyCostMoney(ptlv, itemId);
		PetSkillStudy_Money:SetProperty("MoneyNumber", tostring(ptM));
	end	
	
	if( 4 == g_uitype ) then
		PetSkillStudy_AskMoney(selidx);
		PetSkillStudy_Accept:Disable();
	end
	
	if( 6 == g_uitype and g_selidx ~= selidx) then
		PetSkillStudy_Text1:SetText("Tu¥n tra trân thú l¾n d¥n dçn!");
		PetSkillStudy_Accept:Enable();
		PetSkillStudy_Money:SetProperty("MoneyNumber", "100");
		PetSkillStudy_Money:Show();
	end

	--c¡t trân thú th¶i ði¬m, phóng thích thßþng mµt cái trân thú
	if(g_selidx ~= -1) then
		Pet:SetPetLocation(g_selidx,-1);
	end

	g_selidx = selidx;	--???????
	Pet:SetPetLocation(g_selidx,13);
	Pet:ClosePetSkillStudyMsgBox()

end

function PetSkillStudy_AskMoney( selidx )

	if( -1 == selidx ) then
		return;
	end
	
	local hid,lid = Pet:GetGUID(selidx);

	Clear_XSCRIPT();
	Set_XSCRIPT_Function_Name("PetSkillStudy_Ask_Money");
	Set_XSCRIPT_ScriptID(g_serverScriptId);
	Set_XSCRIPT_Parameter(0,hid);
	Set_XSCRIPT_Parameter(1,lid);
	Set_XSCRIPT_ParamCount(2);
	Send_XSCRIPT();
end

--cån cÑ lña ch÷n trân thú, bi¬u hi®n tß½ng Ñng k¬ lÕi tin tÑc
--function PetSkillStudy_ShowTargetPet(selidx)
	--local selidx = PetSkillStudy_PetList:GetFirstSelectItem();
--	if( -1 == selidx ) then
--		return;
--	end
	
--	Pet:ShowTargetPet(selidx);
--end

----------------------------------------------------------------------------------
--
-- xoay tròn trân thú mô hình (hß¾ng tä)
--
function PetSkillStudy_Modle_TurnLeft(start)
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n b¡t ð¥u
	if(start == 1) then
		PetSkillStudy_PetModel:RotateBegin(-0.3);
	--hß¾ng ngßþc chi«u kim ð°ng h° chuy¬n kªt thúc
	else
		PetSkillStudy_PetModel:RotateEnd();
	end
end

----------------------------------------------------------------------------------
--
--xoay tròn trân thú mô hình (hß¾ng hæu)
--
function PetSkillStudy_Modle_TurnRight(start)
	--hß¾ng hæu xoay tròn b¡t ð¥u
	if(start == 1) then
		PetSkillStudy_PetModel:RotateBegin(0.3);
	--hß¾ng hæu xoay tròn kªt thúc
	else
		PetSkillStudy_PetModel:RotateEnd();
	end
end

-- ð±i m¾i trân thú H÷c m£t biên ActionButton
-- aidx  ActionButtonhß¾ng dçn tra cÑu
-- pidx	 Tay nãi (Packge)nµi v§t ph¦m hß¾ng dçn tra cÑu
function PetSkillStudy_Update(aidxs, pidxs)

	--PushDebugMessage ("PetSkillStudy_Update")
	
	local aidx = tonumber(aidxs);
	local pidx = tonumber(pidxs);
	
	if(aidx < 1 or aidx > 1) then
		return;
	end
	
	--giäi tr× nguyên lai b¸ b¸ khóa v§t ph¦m
	if("package" == tostring(PETSKILLSTUDY_ACCBTN[aidx][2])) then
		Pet:SkillStudyUnlock(PETSKILLSTUDY_ACCBTN[aidx][3]);
	end
	
	--thiªt trí Tân v§t ph¦m
	local action = EnumAction(pidx, "packageitem");
	if(action:GetID() ~= 0) then
		PETSKILLSTUDY_ACCBTN[aidx][1]:SetActionItem(action:GetID());
		PETSKILLSTUDY_ACCBTN[aidx][2] = "package";
		PETSKILLSTUDY_ACCBTN[aidx][3] = pidx;
	end
	
	if 2 == g_uitype and action:GetID() ~= 0 then
		local slidx = g_selidx;
		local ptlv = Pet:GetTakeLevel(slidx);
		local itemId = action:GetDefineID();
		local ptM = PetSkillStudy_GetTakeBabyCostMoney(ptlv, itemId);
		PetSkillStudy_Money:SetProperty("MoneyNumber", tostring(ptM));
	end
	
	if(1 == g_uitype or 3 == g_uitype or 2 == g_uitype or -1 == g_uitype ) then
		PETSKILLSTUDY_ACCBTN[1][1]:SetPushed(1);
	end

	--trân thú ðánh kÛ nång thß. . . .
	--nªu trß¾c m£t thß cùng süng ð«u ch÷n t¯t l¡m. . . . T¡c tính toán hay không là khai Tân thü ðµng kÛ nång cách. . . . Nªu là t¡c nhi«u l¤y ti«n. . . .
--	if 1 == g_uitype and g_selidx ~= -1 and action:GetID() ~= 0 then
--		if Pet:CheckPetSkillStudyMoreMoneyMode( g_selidx, pidx ) == 1 then
--			PetSkillStudy_Money:SetProperty( "MoneyNumber", g_petSkillStudyMoreMoney );
--		else
--			local ptlv = Pet:GetTakeLevel(g_selidx);
--			local ptM = PetSkillStudy_GetTakeLevelCostMoney(ptlv);
--			PetSkillStudy_Money:SetProperty("MoneyNumber", tostring(ptM));
--		end
--	end

	--trân thú kÛ nång H÷c
--	if (1 == g_uitype) then
--		g_selidx_jns = 1			--s¨ H÷c kÛ nång thß kéo vào ðÕo cø lan sau, lña ch÷n ðÕo cø lan (trß¾c m£t ðÕo cø lan chï có 1cách , thä con nh¢m vào trân thú H÷c kÛ nång)
		--PushDebugMessage ("ðã ð¬ vào kÛ nång thß")
--	end
	
	--trân thú kéo dài s¯ng lâu
	if (3 == g_uitype) then
		g_selidx_ynd = 1			--????????????????????????1?????????????
		--PushDebugMessage ("ðã ð¬ vào Trân Thú Diên Niên Ðan")
	end	
	if (2 == g_uitype) then
		g_selidx_htjz = 1
	end	
	if (CurUIType == UITYPE_LIANSHOUDAN) then
		g_selidx_lsd = 1
	end	
	Pet:ClosePetSkillStudyMsgBox()

end

--xØ lý ActionButtonði¬m ðánh
function PetSkillStudy_Btn_Click(aidx)
	if(aidx < 1 or aidx > 1) then
		return;
	end
	
	for i=1,1 do
		if( i == aidx ) then
			PETSKILLSTUDY_ACCBTN[i][1]:SetPushed(1);
		else
			PETSKILLSTUDY_ACCBTN[i][1]:SetPushed(0);
		end
	end
	
end

function PetSkillStudy_PetReset( PetIndex, ItemPos ) --????
	
	if (-1 == PetIndex ) then
		PushDebugMessage("Xin lña ch÷n trân thú.");
		return;
	end
	if(-1 == ItemPos ) then
		PushDebugMessage("C¥n Luy®n Thú Ðan");
		return;
	end
		
	local hid, lid = Pet:GetGUID(PetIndex);
	Clear_XSCRIPT();
	Set_XSCRIPT_Function_Name("ResetPetAttrPt");
	Set_XSCRIPT_ScriptID( 800107 );
	
	Set_XSCRIPT_Parameter(0,hid);
	Set_XSCRIPT_Parameter(1,lid);
	Set_XSCRIPT_Parameter(2,ItemPos);
	Set_XSCRIPT_ParamCount(3)
	
	Send_XSCRIPT();
	
end

function PetSkillStudy_Zhuanxingdan( PetIndex, ItemPos ) --????
	
	if (-1 == PetIndex ) then
		PushDebugMessage("Xin lña ch÷n trân thú.");
		return;
	end
	if(-1 == ItemPos ) then
		PushDebugMessage("C¥n Chuy¬n Tính Ðan.");
		return;
	end
		
	local hid, lid = Pet:GetGUID(PetIndex);
	Clear_XSCRIPT();
	Set_XSCRIPT_Function_Name("ZhuanXingdian");
	Set_XSCRIPT_ScriptID( UITYPE_ZHUANXINGDAN );
	
	Set_XSCRIPT_Parameter(0,hid);
	Set_XSCRIPT_Parameter(1,lid);
	Set_XSCRIPT_Parameter(2,ItemPos);
	Set_XSCRIPT_ParamCount(3)
	
	Send_XSCRIPT();
	
end


--xØ lý ngß¶i ch½i xác nh§n phäi làm chuy®n tình, cån cÑ g_uitype
function PetSkillStudy_Do()
	local saidx = -1;	--ActionButton?????
	local slidx = g_selidx;	--ListBox?????
	
	--chúc khäi  2007-8-17
	--trß¾c m¡t chï dùng 1 cái ActionButtons¨ không nªu tu¥n hoàn tra tìm trß¾c m£t r¯t cuµc kích hoÕt chính là ngß¶i nào. . . .
	--không nên nhß v§y làm cho nói. . . . Ðß½ng m¤t ði tiêu ði¬m th¶i ði¬m cho dù phóng có v§t ph¦m cûng s¨ nói không có v§t ph¦m. . . .
	--for i=1,1 do
	--	if(PETSKILLSTUDY_ACCBTN[i][1]:GetProperty("Checked") == "True") then
	--		saidx = i;
	--		break;
	--	end
	--end
	--nói thÆng kích hoÕt chính là ð® 1 cái ActionButtonlà ðªn n½i. . . .
	saidx = 1;
	--chúc khäi  2007-8-17

	--PushDebugMessage ("PetSkillStudy_Do " .. g_uitype);
	
	if CurUIType == UITYPE_LIANSHOUDAN then
		if (-1 == slidx) then
			PushDebugMessage("Xin lña ch÷n trân thú.");
			return;
		end
		if(-1 == g_selidx_lsd) then
			PushDebugMessage("C¥n Luy®n Thú Ðan");
			return;
		end
		PetSkillStudy_PetReset( slidx, PETSKILLSTUDY_ACCBTN[saidx][3] )
		PetSkillStudy_Hide()
		return
	end

	if CurUIType == UITYPE_ZHUANXINGDAN then
		if (-1 == slidx) then
			PushDebugMessage("Xin lña ch÷n trân thú.");
			return;
		end
		if(-1 == saidx) then
			PushDebugMessage("C¥n Chuy¬n Tính Ðan.");
			return;
		end
		PetSkillStudy_Zhuanxingdan( slidx, PETSKILLSTUDY_ACCBTN[saidx][3] )
		PetSkillStudy_Hide()
		return
	end
	
	--slidx = PetSkillStudy_PetList:GetFirstSelectItem();
	--AxTrace(0,0,"saidx: "..saidx.." slidx: "..slidx.." g_uitype: "..g_uitype);
--	if(1 == g_uitype) then
--		--bình thß¶ng kÛ nång H÷c
--		if (-1 == slidx) then
--			PushDebugMessage("xin lña ch÷n trân thú. ");
--			return;
--		end
--		if(-1 == g_selidx_jns) then								-- b·i vì m£t khác ch÷n hÕng hµi sØ døng saidx, vì không änh hß·ng m£t khác ch÷n hÕng, n½i này sØ døng con nh¢m vào trân thú kÛ nång H÷c g_selidx_jns
--			PushDebugMessage("c¥n kÛ nång thß. ");
--			return;
--		end
	if(2 == g_uitype) then
		--còn ð°ng
		if (-1 == slidx) then
			PushDebugMessage("Xin lña ch÷n trân thú.");
			return;
		end
		if(-1 == g_selidx_htjz) then
			PushDebugMessage("C¥n còn ð°ng quy¬n trøc.");
			return;
		end
	elseif(3 == g_uitype) then
		--kéo dài s¯ng lâu
		if (-1 == slidx) then
			PushDebugMessage("Xin lña ch÷n trân thú.");
			return;
		end
		if(-1 == g_selidx_ynd) then								-- ?????????saidx?????????????????????????g_selidx_ynd
			PushDebugMessage("#{ZSSM_090113_01}");	-- "Xin ð¬ vào Trân Thú Diên Niên Ðan."
			return;
		end
	elseif(4 == g_uitype) then
		--thu¥n dßÞng
		if (-1 == slidx) then
			PushDebugMessage("Xin lña ch÷n trân thú.");
			return;
		end
	else
		--ðây là gì
		--PetSkillStudy_Hide();
		--return;
	end
	
	--cån cÑ g_uitypeðªn xØ lý
	--kéo dài s¯ng lâu
	if(3 == g_uitype) then
		Pet:SkillStudy_Do(g_uitype, slidx, PETSKILLSTUDY_ACCBTN[saidx][3]);
	--trân thú kÛ nång H÷c
--	elseif(1 == g_uitype) then
--		local pM = Player:GetData("MONEY") + Player:GetData("MONEY_JZ");	--giao tØ thông døng  Vega
--		local nM = tonumber(PetSkillStudy_Money:GetProperty("MoneyNumber"));
--		if( pM < nM) then
--			PushDebugMessage("ti«n tài không ðü, không th¬ H÷c kÛ nång");
--			return;
--		end
--		
--		-- nªu là H÷c hai cái khác nhau loÕi thü ðµng kÛ nång
--		if Pet:CheckPetSkillStudyMoreMoneyMode( slidx, PETSKILLSTUDY_ACCBTN[saidx][3] ) == 1 then
--			Pet:OpenPetSkillStudyMsgBox()				-- thông tri hµ khách ðoan thuyên chuy¬n  MessageBox_Self m£t biên
--			--PushDebugMessage ("chuy¬n t¾i  MessageBox_Self m£t biên")
--			return
--		else			
--			Pet:SkillStudy_Do(g_uitype, slidx, PETSKILLSTUDY_ACCBTN[saidx][3]);			
--			g_stduySkill = true;	--ðã h÷c qua kÛ nång			
--			--PushDebugMessage("ði«u chïnh thØ tin tÑc: KÛ nång ðã h÷c ðßþc	");	
--		end
	--còn ð°ng
	elseif(2 == g_uitype) then
		--local pM = Player: GetData("MONEY") + Player: GetData("MONEY_JZ");          --giao tØ thông døng  Vega
		--local nM = tonumber(PetSkillStudy_Money:GetProperty("MoneyNumber"));
		--AxTrace(0,0,"Money pM:" .. tostring(pM) .. " nM:" .. tostring(nM));
		--if( pM >= nM) then
		--        Pet:SkillStudy_Do(g_uitype, slidx, PETSKILLSTUDY_ACCBTN[saidx][3]);
		--else
		--	PushDebugMessage("ti«n tài không ðü, không th¬ còn ð°ng");
		--	return;
		--end
	--thu¥n dßÞng
	elseif(4 == g_uitype) then
		local pM = Player:GetData("MONEY") + Player:GetData("MONEY_JZ");	--???? Vega
		local nM = tonumber(PetSkillStudy_Money:GetProperty("MoneyNumber"));
		--AxTrace(0,0,"Money pM:" .. tostring(pM) .. " nM:" .. tostring(nM));
		if(100 == tonumber(Pet:GetHappy(slidx)) ) then	--and tonumber(Pet:GetHP(slidx)) == tonumber(Pet:GetMaxHP(slidx))
			PushDebugMessage("Không c¥n thu¥n dßÞng");
			return;
		end
		
		if( pM >= nM) then
			local hid,lid = Pet:GetGUID(slidx);
			Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("PetSkillStudy_Domestication");
			Set_XSCRIPT_ScriptID(g_serverScriptId);
			Set_XSCRIPT_Parameter(0,hid);
			Set_XSCRIPT_Parameter(1,lid);
			Set_XSCRIPT_ParamCount(2);
			Send_XSCRIPT();
		else
			PushDebugMessage("Ti«n tài không ðü, không th¬ thu¥n dßÞng");
			return;
		end
	elseif(6 == g_uitype and -1 ~= slidx) then
		if slidx < 0 or slidx >= Pet:GetPet_Count() then return end
		local hid,lid = Pet:GetGUID(slidx);
		Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnInquiryForGrowRate");
		Set_XSCRIPT_ScriptID(1050);
		Set_XSCRIPT_Parameter(0,hid);
		Set_XSCRIPT_Parameter(1,lid);
		Set_XSCRIPT_ParamCount(2);
		Send_XSCRIPT();
		return;
	elseif(7 == g_uitype and -1 ~= slidx) then
		local hid,lid = Pet:GetGUID(slidx);
		Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("OnAcceptPetTitle");
		Set_XSCRIPT_ScriptID(1031);
		Set_XSCRIPT_Parameter(0,g_serverNpcId);
		Set_XSCRIPT_Parameter(1,hid);
		Set_XSCRIPT_Parameter(2,lid);
		Set_XSCRIPT_ParamCount(3);
		Send_XSCRIPT();
		--c¥n ðóng cØa m£t biên
		--return;
	end
	
	--còn ð°ng ho£c trân thú H÷c kÛ nång sau cØa s± không liên quan bª
	if (2 ~= g_uitype) and (1 ~= g_uitype) then
		PetSkillStudy_Hide();
	end
	
	--nªu là trân thú H÷c kÛ nång
	--if (1 == g_uitype) then		
	--	Pet:ShowPetList(1)		--lÕi Tá Khai trân thú li®t bi¬u
	--end	
	Pet:SetPetLocation(g_selidx,-1);
end

--cØa s± che d¤u ti«n trß¾c s¨ tay nãi trung b¸ b¸ khóa v§t ph¦m giäi khóa
function PetSkillStudy_Unlock()
	for i=1,1 do
		if("package" == tostring(PETSKILLSTUDY_ACCBTN[i][2])) then
			Pet:SkillStudyUnlock(PETSKILLSTUDY_ACCBTN[i][3]);
		end
	end
	
	Pet:SkillStudy_MenPaiSkill_Clear();
end

--cØa s± che d¤u hàm s¯
function PetSkillStudy_Hide()

	Pet:ClosePetSkillStudyMsgBox()

	this:CareObject(g_clientNpcId, 0, "PetSkillStudy");
	
	PetSkillStudy_Unlock();
	this:Hide();
	Pet:ShowPetList(-1);
	if( g_selidx ~= -1 )then
		Pet:SetPetLocation(g_selidx,-1);
	end
	g_selidx = -1;
	g_stduySkill = false;
	
end

--sinh thành trân thú môn phái kÛ nång tß½ng quan action, cûng cùng uithßþng buttonliên h® thßþng
function PetSkillStudy_GenMenPaiSkill()
	--if(2 == g_uitype) then
	--	--sinh thành action
	--	for i=2,4 do
	--		PETSKILLSTUDY_ACCBTN[i-1][2] = "menpai";
	--		PETSKILLSTUDY_ACCBTN[i-1][3] = Get_XParam_INT(i);
	--	end
	--	
	--	Pet:SkillStudy_MenPaiSkill_Created(PETSKILLSTUDY_ACCBTN[1][3],PETSKILLSTUDY_ACCBTN[2][3],PETSKILLSTUDY_ACCBTN[3][3]);
	--	
	--	--ph¯i trí action
	--	for k=1,3 do
	--		local action = Pet:EnumPetSkill(-4444, k-1, "petskill");
	--		if(action:GetID() ~= 0) then
	--			PETSKILLSTUDY_ACCBTN[k][1]:SetActionItem(action:GetID());
	--		end		
	--	end
	--	
	--end
end

function PetSkillStudy_Frame_OnHiden()

	Pet:ClosePetSkillStudyMsgBox()
	PetSkillStudy_MultiIMEEditBox:SetProperty("DefaultEditBox", "False");
	this:CareObject(g_clientNpcId, 0, "PetSkillStudy");
	PetSkillStudy_Unlock();
	this:Hide();
	PetSkillStudy_PetModel:SetFakeObject("")
	Pet:ShowPetList(-1);
	if g_selidx >= 0 and g_selidx < Pet:GetPet_Count() then Pet:SetPetLocation(g_selidx,-1) end
	g_selidx = -1;
	g_stduySkill = false;
end

function PetSkillStudy_CareEventHandle(careId, op, distance)
		if(nil == careId or nil == op or nil == distance) then
			return;
		end
		
		if(tonumber(careId) ~= g_clientNpcId) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(op == "distance" and tonumber(distance)>MAX_OBJ_DISTANCE or op=="destroy") then
			PetSkillStudy_Hide();
		end
end

function PetSkillStudy_ShowPetGrow(nGrowLevel)
	-- A growth result updates text only; do not recreate the preview during its refresh.
	if g_uitype ~= 6 or not this:IsVisible() then return end
	nGrowLevel = tonumber(nGrowLevel)
	if not nGrowLevel or nGrowLevel < 1 or nGrowLevel > 5 or math.floor(nGrowLevel) ~= nGrowLevel then return end
	local strTbl = {"S½ C¤p","Xu¤t S¡c","Ki®t Xu¤t","Trác Vi®t","Toàn MÛ"};
	PetSkillStudy_Text1:SetText("TÖ l® trß·ng thành: #R"..strTbl[nGrowLevel].."#W.")
	PetSkillStudy_Accept:Disable()
	PetSkillStudy_Skill1:Hide()
end

function PetSkillStudy_GetTakeLevelCostMoney(ptlv)
	if(nil == ptlv) then return 0; end
	if(nil == g_tlvcostmoney[ptlv]) then return 0; end
	
	return g_tlvcostmoney[ptlv];
end

function PetSkillStudy_GetTakeBabyCostMoney(ptlv, itemId)
	if(nil == ptlv) then return 0; end
	if(nil == g_tbabaymoney[ptlv]) then return 0; end
	
	local costMoney = g_tbabaymoney[ptlv];
	
	--AxTrace(0, 0, "costMoney=". . CostMoney. . ". ");
	
	--chung c¤p còn ð°ng quy¬n trøc thu phí giáng t¾i 90%
	if itemId and itemId ~= -1 then
		--AxTrace(0, 0, "itemId=". . ItemId. . ". ");
		if itemId == 30503011 or itemId == 30503012 then
			--Trân Thú Hoàn Ð°ng Quy¬n Trøc /Cao C¤p Trân Thú Hoàn Ð°ng Quy¬n Trøc
		elseif itemId == 30503016 or itemId == 30503017 or itemId == 30503018 or itemId == 30503019 or itemId == 30503020 then
			--Chung C¤p Trân Thú Hoàn Ð°ng Quy¬n Trøc
			costMoney = (costMoney * 90) / 100;
			if costMoney <= 0 then
				costMoney = 1;
			end
		else
			--cùng loÕi  Hoàn Ð°ng Ðan: Th¯ TØ
			costMoney = costMoney / 100;
			if costMoney <= 0 then
				costMoney = 1;
			end
		end
	end
	--AxTrace(0, 0, "ret costMoney=". . CostMoney. . ". ");
	
	return costMoney;
end

--trân thú kÛ nång H÷c: Hai cái khác nhau loÕi thü ðµng kÛ nång xác nh§n'H÷c'(nên sñ ki®n ·  MessageBox_Self m£t biên trung  PET_SKILL_STUDY_CONFIRM sñ ki®n trung gây ra)
function PetSkillStudy_ConfirmPetSkillStudy()

	--PushDebugMessage ("PetSkillStudy_ConfirmPetSkillStudy")

	local saidx = g_selidx_jns
	local slidx = g_selidx

	--trß¾c m£t hay không là trân thú kÛ nång H÷c m£t biên. . . .
	if 1 ~= g_uitype then
		return
	end

	if (-1 == slidx) then
		PushDebugMessage("Xin lña ch÷n trân thú.")
		return
	end

	if(-1 == saidx) then
		PushDebugMessage("C¥n kÛ nång thß.")
		return
	end

	local pM = Player:GetData("MONEY") + Player:GetData("MONEY_JZ")   --???? Vega
	local nM = tonumber(PetSkillStudy_Money:GetProperty("MoneyNumber"))
	if pM < nM then
		PushDebugMessage("Ti«n tài không ðü, không th¬ H÷c kÛ nång")
		return
	end

	Pet:SkillStudy_Do( g_uitype, slidx, PETSKILLSTUDY_ACCBTN[saidx][3] )

	g_stduySkill = true;	--??????
	--PushDebugMessage("ði«u chïnh thØ tin tÑc: Thü ðµng kÛ nång ðã h÷c ðßþc. ");

end

function PetSkillStudy_Frame_On_ResetPos()
  PetSkillStudy_Frame:SetProperty("UnifiedPosition", g_PetSkillStudy_Frame_UnifiedPosition);
end
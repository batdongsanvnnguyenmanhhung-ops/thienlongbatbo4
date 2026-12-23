
local g_OTHER_COMBO_BOOK = {}
local g_OTHER_BOOK_NAME = {}
local g_OTHER_COMBO_BOOK_TEXT = {}
local g_BOOK_EMPTY_TEST = {}
local g_OtherRate_Skill = {}
local g_SKILL_ACTION = {}
local nBookLevData = 0
local g_MiJiBook = {0,0,0}
local g_TargetMiji_Frame_UnifiedPosition = nil;
function TargetMiji_PreLoad()
	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("OPEN_OTHERPLAYER_MIJI")
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false);
	this:RegisterEvent("ADJEST_UI_POS",false);
end

function TargetMiji_OnLoad()

	g_TargetMiji_Frame_UnifiedPosition = TargetMiji_Frame:GetProperty("UnifiedPosition")
	g_OTHER_COMBO_BOOK[1] = TargetMiji_Miji1_Skill
	g_OTHER_COMBO_BOOK[2] = TargetMiji_Miji2_Skill
	g_OTHER_COMBO_BOOK[3] = TargetMiji_Miji3_Skill

	g_OTHER_BOOK_NAME[1] = TargetMiji_Miji1_name
	g_OTHER_BOOK_NAME[2] = TargetMiji_Miji2_name
	g_OTHER_BOOK_NAME[3] = TargetMiji_Miji3_name

	g_OTHER_COMBO_BOOK_TEXT[1] = TargetMiji_Miji1_level
	g_OTHER_COMBO_BOOK_TEXT[2] = TargetMiji_Miji2_level
	g_OTHER_COMBO_BOOK_TEXT[3] = TargetMiji_Miji3_level

	g_BOOK_EMPTY_TEST[1] = TargetMiji_Miji1_text
	g_BOOK_EMPTY_TEST[2] = TargetMiji_Miji2_text
	g_BOOK_EMPTY_TEST[3] = TargetMiji_Miji3_text

	g_OtherRate_Skill[1] = TargetMiji_InfoFrame_pro1to2
	g_OtherRate_Skill[2] = TargetMiji_InfoFrame_pro2to3

	g_SKILL_ACTION[1] = TargetMiji_InfoFrame_Icon1
	g_SKILL_ACTION[2] = TargetMiji_InfoFrame_Icon2
	g_SKILL_ACTION[3] = TargetMiji_InfoFrame_Icon3
end


function TargetMiji_OnEvent(event)

	if 	( event == "UI_COMMAND" and tonumber( arg0 ) == 201304023 ) then
		if(this:IsVisible()) then
			this:Hide();
			return;
		end
		

		TargetMiji_CleanAll()
		for i = 1,3 do
			g_MiJiBook[i] = DataPool:LuaFnGetTarMiJiInfo(i);
		end
		
		 for i = 1, 3 do
			local theAction = DataPool:CreateActionItemForShow(g_MiJiBook[i],1)
			if (theAction:GetID() ~= 0 ) then
				g_OTHER_COMBO_BOOK[i] : SetActionItem(theAction:GetID())
				TargetMiji_Updata_Book(i-1);
			else
				g_BOOK_EMPTY_TEST[i]:SetText("#{WLMJ_130121_12}")
			end
		 end

		TargetMiji_Miji:SetCheck(1)
		local OtherUnionPos = Variable:GetVariable("OtherUnionPos");
	    if(OtherUnionPos ~= nil) then
		    TargetMiji_Frame:SetProperty("UnifiedPosition", OtherUnionPos);
    	end

		this:Show();
	elseif(event == "ADJEST_UI_POS") then
		TargetMiji_ResetPos()
	elseif(event == "VIEW_RESOLUTION_CHANGED") then
		TargetMiji_ResetPos()
	end

end

function TargetMiji_CleanAll()
	for i =1,3 do
		g_OTHER_COMBO_BOOK[i]:SetActionItem(-1);
		g_OTHER_COMBO_BOOK_TEXT[i]:SetText("")
		g_SKILL_ACTION[i]:SetActionItem(-1)
		g_OTHER_BOOK_NAME[i]:SetText("")
		g_BOOK_EMPTY_TEST[i]:SetText("")
	end
	TargetMiji_InfoFrame_detailtext:ClearAllElement()
	TargetMiji_InfoFrame_detailtext:AddTextElement("#{WLMJ_130121_20}")
	g_OtherRate_Skill[1]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")
	g_OtherRate_Skill[2]:SetText("#{WLMJ_130121_19}".."#{WLMJ_130121_29}")

end

function TargetMiji_AskDeleteBook(Index)

end
function TargetMiji_ResetPos()
	TargetMiji_Frame:SetProperty("UnifiedPosition",g_TargetMiji_Frame_UnifiedPosition)
end

function TargetMiji_GetXiuWeiLevel(xiuweivalue)
	if xiuweivalue >= 0 and xiuweivalue < 300000 then
		return "#{WLMJ_130121_59}"
	elseif xiuweivalue >= 300000 and xiuweivalue < 600000 then
		return "#{WLMJ_130121_60}"
	elseif xiuweivalue >= 600000 and xiuweivalue < 900000 then
		return "#{WLMJ_130121_61}"
	elseif xiuweivalue >= 900000 and xiuweivalue < 1200000 then
		return "#{WLMJ_130121_62}"
	elseif xiuweivalue >= 1200000 and xiuweivalue < 1600000 then
		return "#{WLMJ_130121_63}"
	elseif xiuweivalue >= 1600000 and xiuweivalue < 2000000 then
		return "#{WLMJ_130121_64}"
	elseif xiuweivalue >= 2000000 and xiuweivalue < 2400000 then
		return "#{WLMJ_130121_65}"
	elseif xiuweivalue >= 2400000 and xiuweivalue < 2900000 then
		return "#{WLMJ_130121_66}"
	elseif xiuweivalue >= 2900000 and xiuweivalue < 3400000 then
		return "#{WLMJ_130121_67}"
	elseif xiuweivalue >= 3400000 and xiuweivalue < 3900000 then
		return "#{WLMJ_130121_68}"
	elseif xiuweivalue >= 3900000 and xiuweivalue < 4400000 then
		return "#{WLMJ_130121_69}"
	else
		return "#{WLMJ_130121_69}"
	end
end

function TargetMiji_Updata_Book(Index)
	TargetMiji_InfoFrame_detailtext:ClearAllElement()
	local nID = g_MiJiBook[Index+1]
	local theAction = DataPool:CreateActionItemForShow(nID,1)
	if(theAction:GetID() ~= 0 ) then
		local skill1, skill2, skill3 = DataPool:GetOtherComboBookInfo(Index, "comboskill");
		local rate1, rate2 = DataPool:GetOtherComboBookInfo(Index, "rate");
		local bookname = DataPool:GetOtherComboBookInfo(Index, "bookname");
		local nLevel = DataPool:GetOtherComboBookInfo(Index, "level");
		g_OTHER_BOOK_NAME[Index+1]:SetText("#cfff263"..bookname)
		g_OTHER_COMBO_BOOK_TEXT[Index+1]:SetText("#{WLMJ_130121_13}"..nLevel)
		local rate1str = string.format("%d",rate1/100);
		local rate2str = string.format("%d",rate2/100);
		g_OtherRate_Skill[1]:SetText("#{WLMJ_130121_19}"..rate1str.."%")
		g_OtherRate_Skill[2]:SetText("#{WLMJ_130121_19}"..rate2str.."%")
		local nSumSkill = GetActionNum("skill");
		local thetempAction1 = DataPool:CreateActionItemForShow(skill1,1)
		if thetempAction1 ~=nil and thetempAction1:GetID() > 0 then
			TargetMiji_InfoFrame_Icon1 : SetActionItem(thetempAction1 : GetID())
		end
		local thetempAction2 = DataPool:CreateActionItemForShow(skill2,1)
		if thetempAction2 ~=nil and thetempAction2:GetID() > 0 then
			TargetMiji_InfoFrame_Icon2 : SetActionItem(thetempAction2 : GetID())
		end
		local thetempAction3 = DataPool:CreateActionItemForShow(skill3,1)
		if thetempAction3 ~=nil and thetempAction3:GetID() > 0 then
			TargetMiji_InfoFrame_Icon3 : SetActionItem(thetempAction3 : GetID())
		end
		local bookdesc = DataPool:GetOtherComboBookInfo(Index, "bookdesc");
		TargetMiji_InfoFrame_detailtext:AddTextElement(bookdesc);
		TargetMiji_SetSelectState(Index+1)
	else
		TargetMiji_InfoFrame_detailtext:AddTextElement("#{WLMJ_130121_20}")
	end
end

function TargetMiji_SetSelectState(Index)
	for i=1, 3 do
		if( i == Index) then
			g_OTHER_COMBO_BOOK[i]:SetPushed(1)
		else
			g_OTHER_COMBO_BOOK[i]:SetPushed(0)
		end
	end
end

function TargetMiji_Updata_All_Book()

end

function TargetMiji_Updata_All_BookLevel()

end

function TargetMiji_Book_Clicked(Index)
	local nID = g_MiJiBook[Index+1]
	local theAction = DataPool:CreateActionItemForShow(nID,1)
	if ( theAction ~= nil and theAction:GetID() > 0 ) then
		TargetMiji_Updata_Book(Index)
	end
end

function TargetMiji_Close()
	this:Hide()
end

--***************************************************************
--trang b¸
function TargetMiji_OtherEquip_Down()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201810071)
	TargetMiji_Close()
end

-- tß li®u
--
function TargetMiji_TargetData_Down()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPrivatePage("other")
	TargetMiji_Close()
end

--
-- trân thú
--
function TargetMiji_OtherPet_Down()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenPetFrame("other");
	TargetMiji_Close()
end

--Th¥n Mµc Vß½ng Ðïnh
function TargetMiji_TargetShenDing_Down()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	local nLevel = CachedTarget:GetData("LEVEL",1);
	if nLevel == nil or nLevel < 15 then
		PushDebugMessage( "#{XLDL_140606_63}" );
	else
		PushEvent("UI_COMMAND",1000000086)
		this:Hide()
	end	
	
end

--
-- kÜ th×a
--
function TargetMiji_OtherArmor_Down()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022110901)
	this:Hide()
end

--võ h°n

function TargetMiji_TargetWuhun_Switch()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	SystemSetup:OpenOtherWuhun();
	this:Hide()
end

--kinh mÕch
function TargetMiji_OtherJingMai_Down()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",201304023)
	this:Hide()
end

function TargetMiji_ZhenYuan_Down()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",1000000092)
	this:Hide()
end


function TargetMiji_TargetInfant_Switch()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",89014543)
	this:Hide()
end

function TargetMiji_JueWei_Page_Switch()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1);
	PushEvent("UI_COMMAND",2022031381);
	this:Hide()
end

function TargetMiji_OpenBaoJian()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",1000000083)
	this:Hide()
end

function TargetMiji_OpenWuYi()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1)
	PushEvent("UI_COMMAND",2019012005)
	this:Hide()
end

function TargetMiji_OpenShenQi()
	Variable:SetVariable("OtherUnionPos", TargetMiji_Frame:GetProperty("UnifiedPosition"), 1)
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name("SuperWeaponDIYSkill_OpenUI_Target")
		Set_XSCRIPT_ScriptID(892471)
		Set_XSCRIPT_Parameter(0,GetTargetMenuGUID())
		Set_XSCRIPT_ParamCount(1)
	Send_XSCRIPT();
	this:Hide()
end


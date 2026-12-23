local g_CDK1_UnifiedPosition

local g_CDK1_ActionButton = {}

local g_CDK1_ActionButton_Num = {}



local g_CDK1_ItemList = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}



local g_CDK1_ItemListNum = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}



function CDK1_PreLoad()

	this:RegisterEvent("UI_COMMAND",true);

	this:RegisterEvent("ADJEST_UI_POS",false)

	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)

	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false)	--???????

end



function CDK1_OnLoad()

    g_CDK1_ItemList = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}

	g_CDK1_ItemListNum = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}

	g_CDK1_UnifiedPosition = CDK1_Frame:GetProperty("UnifiedPosition")

	g_CDK1_ActionButton[1] = CDK1_Page2_Item1_Icon1

	g_CDK1_ActionButton[2] = CDK1_Page2_Item1_Icon2

	g_CDK1_ActionButton[3] = CDK1_Page2_Item1_Icon3

	g_CDK1_ActionButton[4] = CDK1_Page2_Item1_Icon4

	g_CDK1_ActionButton[5] = CDK1_Page2_Item1_Icon5

	g_CDK1_ActionButton[6] = CDK1_Page2_Item2_Icon1

	g_CDK1_ActionButton[7] = CDK1_Page2_Item2_Icon2

	g_CDK1_ActionButton[8] = CDK1_Page2_Item2_Icon3

	g_CDK1_ActionButton[9] = CDK1_Page2_Item2_Icon4

	g_CDK1_ActionButton[10] = CDK1_Page2_Item2_Icon5

	g_CDK1_ActionButton[11] = CDK1_Page2_Item3_Icon1

	g_CDK1_ActionButton[12] = CDK1_Page2_Item3_Icon2

	g_CDK1_ActionButton[13] = CDK1_Page2_Item3_Icon3

	g_CDK1_ActionButton[14] = CDK1_Page2_Item3_Icon4

	g_CDK1_ActionButton[15] = CDK1_Page2_Item3_Icon5

	g_CDK1_ActionButton[16] = CDK1_Page2_Item4_Icon1

	g_CDK1_ActionButton[17] = CDK1_Page2_Item4_Icon2

	g_CDK1_ActionButton[18] = CDK1_Page2_Item4_Icon3

	g_CDK1_ActionButton[19] = CDK1_Page2_Item4_Icon4

	g_CDK1_ActionButton[20] = CDK1_Page2_Item4_Icon5



	g_CDK1_ActionButton_Num[1] = CDK1_Page2_Item1_Icon1_txt

	g_CDK1_ActionButton_Num[2] = CDK1_Page2_Item1_Icon2_txt

	g_CDK1_ActionButton_Num[3] = CDK1_Page2_Item1_Icon3_txt

	g_CDK1_ActionButton_Num[4] = CDK1_Page2_Item1_Icon4_txt

	g_CDK1_ActionButton_Num[5] = CDK1_Page2_Item1_Icon5_txt

	g_CDK1_ActionButton_Num[6] = CDK1_Page2_Item2_Icon1_txt

	g_CDK1_ActionButton_Num[7] = CDK1_Page2_Item2_Icon2_txt

	g_CDK1_ActionButton_Num[8] = CDK1_Page2_Item2_Icon3_txt

	g_CDK1_ActionButton_Num[9] = CDK1_Page2_Item2_Icon4_txt

	g_CDK1_ActionButton_Num[10] = CDK1_Page2_Item2_Icon5_txt

	g_CDK1_ActionButton_Num[11] = CDK1_Page2_Item3_Icon1_txt

	g_CDK1_ActionButton_Num[12] = CDK1_Page2_Item3_Icon2_txt

	g_CDK1_ActionButton_Num[13] = CDK1_Page2_Item3_Icon3_txt

	g_CDK1_ActionButton_Num[14] = CDK1_Page2_Item3_Icon4_txt

	g_CDK1_ActionButton_Num[15] = CDK1_Page2_Item3_Icon5_txt

	g_CDK1_ActionButton_Num[16] = CDK1_Page2_Item4_Icon1_txt

	g_CDK1_ActionButton_Num[17] = CDK1_Page2_Item4_Icon2_txt

	g_CDK1_ActionButton_Num[18] = CDK1_Page2_Item4_Icon3_txt

	g_CDK1_ActionButton_Num[19] = CDK1_Page2_Item4_Icon4_txt

	g_CDK1_ActionButton_Num[20] = CDK1_Page2_Item4_Icon5_txt



end



function CDK1_OnEvent(event)

	if ( event == "UI_COMMAND" and tonumber(arg0) == 612 ) then 

	    CDK1_UpDate()

		this:Show()

	elseif ( event == "UI_COMMAND" and tonumber(arg0) == 20201214 ) then 

        GameProduceLogin:OpenURL(Get_XParam_STR(0))

	elseif (event == "ADJEST_UI_POS" ) then

		CDK1_On_ResetPos()

	elseif (event == "VIEW_RESOLUTION_CHANGED") then

		CDK1_On_ResetPos()

	elseif (event == "HIDE_ON_SCENE_TRANSED") then

		this:Hide()

	end

end



function CDK1_UpDate()

    local nServerData_1 = Split( Get_XParam_STR(0), ",")

    local nServerData_2 = Split( Get_XParam_STR(1), ",")

	for i = 1,20 do

	    g_CDK1_ActionButton_Num[i]:Hide()

		g_CDK1_ActionButton[i]:Hide()

		if nServerData_1[i] ~= nil and nServerData_1[i] ~= "" then

		    local theAction = DataPool:CreateActionItemForShow(tonumber(nServerData_1[i]),0) --GemMelting:UpdateProductAction(tonumber(nServerData_1[i]));

			g_CDK1_ActionButton[i]:SetActionItem(theAction:GetID());

			g_CDK1_ActionButton[i]:Show()

			g_CDK1_ActionButton_Num[i]:Show()

			g_CDK1_ActionButton_Num[i]:SetText(nServerData_2[i])

		end

	end

end



function CDK1_InputOK()

    local cardNum = CDK1_Input:GetText();

	if cardNum == nil then

	    PushDebugMessage("Nhập mã CD-KEY.");

	    return

	end



	if string.len(cardNum) ~= 14 then

	    PushDebugMessage("Nhập mã CD-KEY không chính xác.");

		return

	end



	CDK1_Input:SetText("");

    NewUserCard(cardNum);

end



function CDK1_InputOK_test()

Clear_XSCRIPT()

Set_XSCRIPT_Function_Name("ChackeCDKforItem"); 	

Set_XSCRIPT_ScriptID(909099);

Set_XSCRIPT_ParamCount(0);

Send_XSCRIPT()

end



function CDK1_On_ResetPos()

	CDK1_Frame:SetProperty("UnifiedPosition", g_CDK1_UnifiedPosition);

end



function CDK1_OnClose()

	this:Hide()

end



function CDK1_OnHiden()

	this:Hide()

end


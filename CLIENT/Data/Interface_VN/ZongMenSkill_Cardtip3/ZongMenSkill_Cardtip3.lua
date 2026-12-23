--!!!reloadscript =ZongMenSkill_Cardtip3



local g_left, g_top, g_right, g_bottom



local g_BaseStr = {	

	"#c614e301 cấp: %s",

	"#c614e302 cấp: %s",

	"#c614e303 cấp: %s",

	"#c614e304 cấp: %s",

	"#c614e305 cấp: %s",

}



local g_BaseStr_Green = {	

	"#{XZJC_200309_318}",

	"#{XZJC_200309_319}",

	"#{XZJC_200309_320}",

	"#{XZJC_200309_321}",

	"#{XZJC_200309_322}",

}



local g_SkillCardID = 0

local nIdex = 0

function ZongMenSkill_Cardtip3_PreLoad()

	this:RegisterEvent("UI_COMMAND",true)

end



function ZongMenSkill_Cardtip3_OnLoad()	

	g_left = 0

	g_top  = 0

	g_right = 0

	g_bottom = 0

end										



function ZongMenSkill_Cardtip3_OnEvent(event)

	

	if event == "UI_COMMAND" and tonumber(arg0) == 2021182604 then		

		nIdex = tonumber(arg1)

		g_SkillCardID = tonumber(arg2)

		ZongMenSkill_Cardtip3_Update()

		this:Show()

	end

	if event == "UI_COMMAND" and tonumber(arg0) ==  2021822605 then

		ZongMenSkill_TextInfo(arg1, arg2, arg3)

	end

			

end



function ZongMenSkill_Cardtip3_Update()



	ZongMenSkill_Cardtip3_PageHeader:SetText("#GHiệu quả Tuyệt học")

	ZongMenSkill_Cardtip3List:ClearAllElement()

	ZongMenSkill_Cardtip3List:AddTextElement("#GHiệu quả Tuyệt học")

	local ID = 0

	if nIdex == 1 then

		ID = 0

	elseif nIdex == 2 then

		ID = 1

	elseif nIdex == 3 then

		ID = 2

	end

	

	local strDesc = ""

	for i = 1, 5 do



		strDesc = Lua_GetSectDesc(g_SkillCardID-1,i-1, ID)

		local strTemp = string.format(g_BaseStr[i], tostring(strDesc))

		ZongMenSkill_Cardtip3List:AddTextElement("#r"..strTemp)

	end

	

	-- ZongMenSkill_Cardtip3List:AddTextElement("#r".."#{XZJC_200309_323}")

	

	-- local strExtraDesc = LuaFnSkillCardExtraDesc(g_SkillCardID, 1)

	-- ZongMenSkill_Cardtip3List:AddTextElement("#r#c614e30"..strExtraDesc)

	-- strExtraDesc = LuaFnSkillCardExtraDesc(g_SkillCardID, 3)

	-- ZongMenSkill_Cardtip3List:AddTextElement("#r#c614e30"..strExtraDesc)

	-- strExtraDesc = LuaFnSkillCardExtraDesc(g_SkillCardID, 5)

	-- ZongMenSkill_Cardtip3List:AddTextElement("#r#c614e30"..strExtraDesc)

	

end



function ZongMenSkill_Cardtip3_CloseClicked()

	this:Hide()

end



function ZongMenSkill_Cardtip3_OnHide()



end



function ZongMenSkill_TextInfo(strUIName, strTips, strTitle)

	if not strUIName or not strTips then 

		PushDebugMessage("ZongMenSkill_HelpTextInfo Param No nil  UIName:"..(strUIName or "nil").." strTips:"..(strTips or "nil"));

	end

	if strTips == "" then this:Hide() return end

	this:Show()

	ZongMenSkill_Cardtip3_PageHeader:SetText(strTitle or "")

	ZongMenSkill_Cardtip3List:ClearAllElement();

	ZongMenSkill_Cardtip3List:AddTextElement(strTips)

end
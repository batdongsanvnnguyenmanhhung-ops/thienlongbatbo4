
local g_JiaNianHua_Level = 15
local g_ChangXiuGe_Level = 15
local g_ChangXiuGe_Day= 20210101 --??????? --20221014 ???? ?????? ????????

--===============================================
-- OnLoad()
--===============================================
function JiaNianHua_PreLoad()
	this:RegisterEvent("PLAYER_ENTERING_WORLD" );	-- ??world
	this:RegisterEvent("UNIT_LEVEL");				-- ??
end

function JiaNianHua_OnLoad()

end

--===============================================
-- OnEvent()
--===============================================
function JiaNianHua_OnEvent( event )
	
	if event == "PLAYER_ENTERING_WORLD" then
		JiaNianHua_UpdateUI()
		
	elseif event == "UNIT_LEVEL" then
		JiaNianHua_UpdateUI()
	end

end

function JiaNianHua_UpdateUI()
	JiaNianHua_Update_ChangXiuGe()
	--JiaNianHua_Update_JiaNianHua()
end

--===============================================
-- Bn2Click()
--===============================================
function JiaNianHua_Clicked( index )
	if index == 1 then
		JiaNianHua_Click_ChangXiuGe()
		
	elseif index == 2 then
		--JiaNianHua_Click_JiaNianHua()
		
	end
end

--Sß¾ng tú các công nång nh§p kh¦u
function JiaNianHua_Update_ChangXiuGe()
	
	--ngày
	local curDay = tonumber(DataPool:GetServerDayTime());	
	if curDay < g_ChangXiuGe_Day or curDay > g_ChangXiuGe_Day then
		JiaNianHua_ChangXiuGe:Hide()
		this:Hide()
		return
	end
	--th¶i gian
	local curTime = tonumber(DataPool:GetServerMinuteTime())
	local curHour = math.floor(curTime/10000)	
	if curHour<10 or curHour>20 then
		JiaNianHua_ChangXiuGe:Hide()
		this:Hide()
		return
	end
	--c¤p b§c	
	local nPlayerLevel = Player:GetData("LEVEL")
	if nPlayerLevel < g_ChangXiuGe_Level then
		JiaNianHua_ChangXiuGe:Hide()
		this:Hide()
		return
	end		
	JiaNianHua_ChangXiuGe:Show()
	this:Show()	
	if curHour<19 then
		JiaNianHua_ChangXiuGeImage:SetToolTip("#{JNHZB_20210929_1}")
	else
		JiaNianHua_ChangXiuGeImage:SetToolTip("#{JNHZB_20210929_2}")
	end
	
end


function JiaNianHua_Click_ChangXiuGe()
	local nPlayerLevel = Player:GetData("LEVEL")
	if nPlayerLevel < g_ChangXiuGe_Level then
		PushDebugMessage("#{JNHZB_20201105_05}")
		return
	end
	
	GameProduceLogin:OpenURL(GetWeblink("WEB_JNHZB"))
end



--Ð¦u Ngß ð° tiêu gia thì gi¶ trñc tiªp công nång nh§p kh¦u: Không c¥n
function JiaNianHua_Update_JiaNianHua()
	--ngày
	local curDay = tonumber(DataPool:GetServerDayTime());
	if curDay < 20201119 or curDay > 20201122 then
		JiaNianHua_DouYu:Hide()
		this:Hide()
		return
	end
	
	local nPlayerLevel = Player:GetData("LEVEL")
	if nPlayerLevel < g_JiaNianHua_Level then
		JiaNianHua_DouYu:Hide()
		this:Hide()
		return
	end
	
	JiaNianHua_DouYu:Show()
	this:Show()
	
	local curTime = tonumber(DataPool:GetServerMinuteTime())
	local curHour = math.floor(curTime/10000)
	
	if curDay <= 20201121 and curHour < 10 then
		--2020 Niên 11 nguy®t 19 t¾i 21 ngày 10 khi: Gia thì gi¶ s¨ · 11 nguy®t 21 ngày 10 khi b¡t ð¥u, kính xin ch¶ mong.
		JiaNianHua_DouYuImage:SetToolTip("#{JNHZB_20201105_01}")
	else
		--2020 Niên 11 nguy®t 21 ngày 10 khi lúc sau: Ði¬m ðánh quan khán Thiên Long gia thì gi¶ hi®n trß¶ng trñc tiªp.
		JiaNianHua_DouYuImage:SetToolTip("#{JNHZB_20201105_02}")
	end
end


function JiaNianHua_Click_JiaNianHua()
	local nPlayerLevel = Player:GetData("LEVEL")
	if nPlayerLevel < g_JiaNianHua_Level then
		PushDebugMessage("#{JNHZB_20201105_03}")
		return
	end
	
	GameProduceLogin:OpenURL(GetWeblink("WEB_JNHZB"))
end






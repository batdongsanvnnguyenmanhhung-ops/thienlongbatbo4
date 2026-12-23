--ActionSkillsStudy_XinfaSkillBKG15
local XINFA_BUTTONS_NUM = 8;
local XINFA_BUTTONS = {};

local SKILL_BUTTONS_NUM = 5;
local SKILL_BUTTONS = {};

local g_XinfaID = {};
local g_XinfaDefineID = {};

local g_SkillID = {};

--           Button  È         Ê Xinfa     ÈÓÚXinfa  nIndex
-- È         Ê Skill     ÈÓÚSkill  nIndex + XINFA_BUTTONS_NUM
local g_CurSelectButton;

--               
local g_CurSelect;

--              Id
local g_CurSelectXinfaId;

local objCared = -1;
local MAX_OBJ_DISTANCE = 3.0;
local g_CheckTimer = 0


local MenPai_UsedAttr = {
[0] = {image = "set:Menpaishuxing image:Shuxing_Dark", Tooltip = "MPZSX_20071221_13", },			--??
[1] = {image = "set:Menpaishuxing image:Shuxing_Fire", Tooltip = "MPZSX_20071221_12",},				--??
[2] = {image = "set:Menpaishuxing image:Shuxing_PoisonFire", Tooltip = "MPZSX_20071221_15",},		--??
[3] = {image = "set:Menpaishuxing image:Shuxing_DarkIce", Tooltip = "MPZSX_20071221_16",},			--??
[4] = {image = "set:Menpaishuxing image:Shuxing_IceDark", Tooltip = "MPZSX_20071221_17",},			--??
[5] = {image = "set:Menpaishuxing image:Shuxing_Poison", Tooltip = "MPZSX_20071221_14",},			--??
[6] = {image = "set:Menpaishuxing image:Shuxing_FIPD", Tooltip = "MPZSX_20071221_18",}, 			--??
[7] = {image = "set:Menpaishuxing image:Shuxing_Ice", Tooltip = "MPZSX_20071221_11",},				--??
[8] = {image = "set:Menpaishuxing image:Shuxing_FirePoison", Tooltip = "MPZSX_20071221_19",},		--??
[9] = {image = "", Tooltip = "T  do",},															--???
[10]= {image = "set:Menpaishuxing image:Shuxing_Dark", Tooltip = "MPZSX_20071221_13",},				--??
[11]= {image = "set:Menpaishuxing image:Shuxing_DarkPoison", Tooltip = "XMPTM_130123_36",},				--??
[12]= {image = "set:Menpaishuxing image:Shuxing_DarkFire", Tooltip = "XMPGG_160524_01",},				--??
[13]= {image = "set:Menpaishuxing image:Shuxing_KunLun", Tooltip = "THDXG_190705_02",},				--???
[14]= {image = "set:Menpaishuxing image:Shuxing_CongRen", Tooltip = "#cfff263tuy t tình c c",},				--???
[15]= {image = "set:Menpaishuxing image:Shuxing_PoisonIce", Tooltip = "XMPHM_210604_38",},				--menpai15 Ac Nhan Coc (as ActionSkill.lua)
[16]= {image = "set:Menpaishuxing image:Shuxing_KunLun", Tooltip = "#cfff263Côn Lôn",},				--menpai16 Con Lon
};

local x990011_g_XinFa = {
	[0] = {1,2,3,4,5,6,55,72},
	[1] = {7,8,9,10,11,12,56,73},
	[2] = {13,14,15,16,17,18,57,74},
	[3] = {19,20,21,22,23,24,58,75},
	[4] = {25,26,27,28,29,30,59,76},
	[5] = {31,32,33,34,35,36,60,77},
	[6] = {37,38,39,40,41,42,61,78},
	[7] = {43,44,45,46,47,48,62,79},
	[8] = {49,50,51,52,53,54,63,80},
    [10] = {64,65,66,67,68,69,70,71},
	[11] = {81,82,83,84,85,86,87,88},
	[12] = {89,90,91,92,93,94,95,96},--??
	[13] = {97,98,99,100,101,102,103,104},--???
	[14] = {105,106,107,108,109,110,111,112},--???
	[15] = {113,114,115,116,117,118,119,120},--Ac Nhan Coc (server XinFa_Sepcial.lua [15], XinFa_V1 113-120)
	[16] = {121,122,123,124,125,126,127,128},--Con Lon (06/12/2026)
}
local x990011_g_exp = {}

x990011_g_exp[1] = {8,27,53,96,149,218,306,414,468,525,585,648,740,837,969,1110,1292,1518,1794,2124,2513,2964,3483,4074,4785,5625,6557,7584,8712,10302,12023,13878,15873,18012,20300,22740,25338,28098,31025,34155,37497,41055,44838,48852,53104,57600,62348,67353,72624,78165,83985,90090,96487,103182,110183,117495,125127,133083,141372,150000,158974,168300,177986,188037,198462,209738,222319,236250,251577,268343,286594,306375,327732,350708,376534,405300,437097,472013,510139,561645,639732,758198,931444,1174470,1502877,1932863,2481229,3165375,4003302,5013608,6215494,7628760,9273807,11171633,13343839,15812625,18600792,21731738,25229464,25630410,26042232,26465153,26899399,27345195,27802767,28272338,28754134,29248380,29755302,30275123,30808069,31354365,31914237,32487908,33075604,33677550,34293972,34925093,35571139,36232335,36908907,37601078,38309074,39033120,39773442,40530263,41303809,42094305,42901977,43727048,44569744,45430290,46308912,47205833,48121279,49055475,50008647,50981018,51972814,52984260,54015582,55067003,56138749,57231045,60357852,63881438,67831654,72238950,77134377,77134377,1}
x990011_g_exp[2] = {23,81,158,288,446,653,917,1242,1404,1575,1755,1944,2219,2511,2907,3330,3875,4554,5382,6372,7538,8892,10449,12222,14355,16875,19670,22752,26136,30906,36068,41634,47619,54036,60899,68220,76014,84294,93074,102465,112490,123165,134514,146556,159312,172800,187043,202059,217871,234495,251955,270270,289461,309546,330548,352485,375380,399249,424116,450000,476922,504900,533957,564111,595385,629213,666957,708750,754730,805028,859782,919125,983195,1052123,1129602,1215900,1311290,1416038,1530417,1684935,1919195,2274593,2794332,3523410,4508630,5798588,7443687,9496125,12009905,15040823,18646482,22886280,27821420,33514898,40031517,47437875,55802375,65195213,75688392,76891230,78126695,79395458,80698197,82035585,83408300,84817013,86262402,87745140,89265905,90825368,92424207,94063095,95742710,97463723,99226812,101032650,102881915,104775278,106713417,108697005,110726720,112803233,114927222,117099360,119320325,121590788,123911427,126282915,128705930,131181143,133709232,136290870,138926735,141617498,144363837,147166425,150025940,152943053,155918442,158952780,162046745,165201008,168416247,171693135,181073555,191644313,203494962,216716850,231403130,231403130,1}
--236
x990011_g_exp[3] = {11,41,79,144,223,326,458,621,702,788,878,972,1109,1256,1454,1665,1937,2277,2691,3186,3769,4446,5225,6111,7178,8438,9835,11376,13068,15453,18034,20817,23810,27018,30449,34110,38007,42147,46537,51233,56245,61583,67257,73278,79656,86400,93521,101030,108935,117248,125978,135135,144731,154773,165274,176243,187690,199625,212058,225000,238461,252450,266978,282056,297692,314606,333479,354375,377365,402514,429891,459563,491597,526061,564801,607950,655645,708019,765209,842468,959597,1137296,1397166,1761705,2254315,2899294,3721844,4748063,6004952,7520411,9323241,11443140,13910710,16757449,20015759,23718938,27901187,32597606,37844196,38445615,39063347,39697729,40349099,41017793,41704150,42408506,43131201,43872570,44632952,45412684,46212104,47031548,47871355,48731861,49613406,50516325,51440957,52387639,53356709,54348503,55363360,56401616,57463611,58549680,59660162,60795394,61955714,63141458,64352965,65590571,66854616,68145435,69463367,70808749,72181919,73583213,75012970,76471526,77959221,79476390,81023372,82600504,84208124,85846568,90536777,95822156,101747481,108358425,115701565,115701565,1}
--45
x990011_g_exp[4] = {30,108,210,384,594,870,1222,1656,1872,2100,2340,2592,2958,3348,3876,4440,5166,6072,7176,8496,10050,11856,13932,16296,19140,22500,26226,30336,34848,41208,48090,55512,63492,72048,81198,90960,101352,112392,124098,136620,149986,164220,179352,195408,212416,230400,249390,269412,290494,312660,335940,360360,385948,412728,440730,469980,500506,532332,565488,600000,635896,673200,711942,752148,793846,838950,889276,945000,1006306,1073370,1146376,1225500,1310926,1402830,1506136,1621200,1748386,1888050,2040556,2246580,2558926,3032790,3725776,4697880,6011506,7731450,9924916,12661500,16013206,20054430,24861976,30515040,37095226,44686530,53375356,63250500,74403166,86926950,100917856,102521640,104168926,105860610,107597596,109380780,111211066,113089350,115016536,116993520,119021206,121100490,123232276,125417460,127656946,129951630,132302416,134710200,137175886,139700370,142284556,144929340,147635626,150404310,153236296,156132480,159093766,162121050,165215236,168377220,171607906,174908190,178278976,181721160,185235646,188823330,192485116,196221900,200034586,203924070,207891256,211937040,216062326,220268010,224554996,228924180,241431406,255525750,271326616,288955800,308537506,308537506,1}
local x990011_g_exp8 = {90,180,360,540,720,1080,1188,1296,1404,1665,1944,2245,2754,3303,4104,4968,6124,7366,8941,10629,12690,15165,18081,21469,28503,42444,57249,72922,120465,133659,147798,162909,179019,196173,214389,233712,254169,275787,298611,322897,348705,376078,405063,435717,468081,502200,538132,575919,615618,657265,700920,746626,794434,844389,896539,950940,1007635,1066671,1128105,1191973,1258335,1327234,1398717,1472841,1549647,1629180,1711498,1796643,1884672,1974424,2065905,2159113,2254054,2350719,2449111,2549232,2651085,2754657,2859966,2966998,3075759,3186247,3298468,3412413,3528085,3645486,3764619,3885471,4008060,4132372,4258413,4386181,4515682,4646907,4779859,4914540,5050953,5189085,5328954,5470546,5613867,5758915,5905696,6054201,6204433,6356394,6510087,6665499,6822648,6981520,7142121,7304449,7468510,7634295,7801807,7971048,8142021,8314713,8489142,8662413,9160581,9664345,10173803,10689049,11210184,11737309,12270528,12809947,13355675,13907824,14466507,15031840,15603945,16182942,16768957,17362119,17962559,18570411,19185815,19808911,20439845,21078765,21725825,22381180,23044991,23717423,24398645,25088831,25788158,26496810,27214973,27942842,28680613,29428491,30186685,30955409,31734884,32525338,33327004,34140123,34964941,35801712,36650700,37512172,38386408,39273691,40174317,41088589,42016819,42959330,43916453,44888531,45875918,46878977,47898086,48933631,49986015,51055651,52142967,53248405,54372421,55515489,56678097,57860749,59063969,60288298,61534297,62802546,64093646,65408221,66746916,68110402,69499374,70914553,72356687,73826555,75324964,76852754,78410796,80000000,81621309,83275706,84964214,86687899,88447872,90245292,92081366,93957354,95874573,97834397,99838262,101887669,103984189,106129465,108325218,110573252,112875454,115233808,117650393,120127393,122667101,125271930,127944417,130687233,133503190,136395255,139366554,142420389,145560247,148789816,152112996,155533916,159056953,162686749,166428230,170286634,174267526,178376834,182620873,187006381,191540549,196231068,201086167,206114663,211326012,216730375,222338676,228162681,234215078,240509571,1}
--7he8
local x990011_g_jin = {}
x990011_g_jin[1] = {5,10,15,20,25,30,35,40,45,50,55,60,65,70,75,84,108,135,168,286,352,429,519,624,744,881,1038,1214,1413,1513,1685,1871,2073,2290,2524,2776,3045,3334,3643,3973,5405,5873,6371,6899,7460,8054,8682,9347,10048,11375,11660,12278,12980,14000,14632,15332,16116,16983,17933,18966,20081,21280,22563,23928,25376,26907,28521,30219,31999,33863,35809,37839,39952,42147,44426,46788,49233,51761,54372,57066,59844,62704,65647,68674,71783,74976,78251,81610,85052,88576,92184,95875,99649,103506,107446,111469,115575,119765,124037,128393,132831,137353,141957,146645,151416,157301,162601,168021,173561,358446,370018,381840,393916,406246,418834,431682,444794,458172,471818,485736,499928,514398,529146,544178,559494,575096,590990,607178,623660,640440,657522,674908,692600,710602,728914,747542,766488,785752,805340,825252,845494,866064,886970,908210,929790,951712,973978,996590,1019552,1042866,1}
x990011_g_jin[2] = {28,56,84,112,140,168,196,224,252,280,308,336,364,392,420,470,602,756,940,1602,1970,2403,2907,3492,4166,4934,5810,6796,7911,8471,9436,10478,11607,12824,14135,15543,17053,18670,20400,22247,30270,32889,35678,38636,41774,45100,48620,52340,56268,63697,65294,68757,72685,78400,81937,85861,90249,95103,100422,106206,112456,119170,126350,133994,142104,150679,159720,169225,179196,189631,200532,211898,223729,236025,248787,262013,275705,289862,304484,319571,335124,351141,367624,384572,401985,419863,438206,457014,476288,496027,516231,536900,558034,579633,601698,624227,647222,670682,694607,718998,743853,769174,794959,821209,847926,880885,910565,940914,971938,2007297.6,2072100.8,2138304,2205924,2274972,2345464.8,2417413.6,2490840.8,2565757.6,2642180.8,2720121.6,2799596.8,2880623.2,2963217.6,3047391.2,3133160.8,3220537.6,3309544,3400191.2,3492490.4,3586464,3682123.2,3779484.8,3878560,3979365.6,4081918.4,4186235.2,4292327.2,4400211.2,4509898.4,4621411.2,4734760.8,4849958.4,4967026.4,5085976,5206824,5329587.2,5454271.2,5580904,5709491.2,5840049.6,1}
x990011_g_jin[3] = {8,15,23,30,38,45,53,60,68,75,83,90,98,105,113,126,161,203,252,429,528,644,779,936,1116,1322,1556,1821,2119,2269,2527,2807,3109,3435,3786,4163,4568,5001,5464,5959,8108,8810,9557,10349,11189,12080,13023,14020,15072,17062,17490,18417,19469,21000,21948,22999,24174,25474,26899,28448,30122,31921,33844,35891,38064,40361,42782,45328,47999,50794,53714,56759,59928,63221,66639,70182,73850,77642,81558,85600,89765,94056,98471,103010,107675,112463,117377,122415,127577,132864,138276,143813,149473,155259,161169,167204,173363,179647,186056,192589,199247,206029,212936,219967,227123,235952,243902,252031,260341,537670,555028,572760,590872,609368,628250,647522,667190,687256,707728,728604,749892,771596,793720,816266,839240,862644,886486,910766,935488,960660,986284,1012362,1038900,1065902,1093372,1121314,1149730,1178628,1208008,1237878,1268240,1299096,1330454,1362316,1394686,1427568,1460966,1494886,1529328,1564300,1}
x990011_g_jin[4] = {30,60,90,120,150,180,210,240,270,300,330,360,390,420,450,504,645,810,1008,1716,2111,2574,3115,3742,4463,5286,6225,7282,8476,9076,10110,11227,12436,13740,15145,16653,18271,20004,21857,23836,32432,35239,38226,41395,44757,48321,52093,56079,60288,68247,69958,73669,77877,84000,87790,91994,96696,101896,107595,113793,120488,127682,135375,143565,152255,161442,171128,181313,191995,203176,214856,227034,239710,252884,266557,280729,295398,310567,326233,342398,359061,376223,393883,412041,430698,449853,469507,489658,510309,531457,553104,575250,597893,621036,644676,668815,693452,718588,744222,770355,796986,824115,851742,879867,908493,943806,975606,1008123,1041363,2150676,2220108,2291040,2363490,2437470,2512998,2590086,2668758,2749026,2830908,2914416,2999568,3086382,3174876,3265062,3356958,3450576,3545940,3643062,3741954,3842640,3945132,4049448,4155600,4263606,4373484,4485252,4598922,4714512,4832034,4951512,5072958,5196384,5321814,5449260,5578740,5710272,5843862,5979540,6117312,6257196,1}
local x990011_g_jin8 = {45,90,135,180,225,270,315,360,405,450,495,540,585,630,675,756,967,1215,1512,1854,2245,2695,3208,3780,4419,5125,5908,6772,7713,7713,7884,8856,9900,11025,12231,13527,14908,16380,17955,19620,26739,29079,31554,34164,36945,39897,43029,46345,49851,53554,57456,61569,65893,70434,75199,80194,85423,90895,96610,102577,108801,115285,122044,129069,136377,143973,151852,160033,168511,177300,186403,195817,205560,215631,225900,236367,247032,257895,268956,280215,291667,303322,315171,327222,339466,351909,364554,377392,410521,442417,475353,516649,551844,588073,523534,569934,609588,658768,709425,752791,806224,861138,917527,975397,1065649,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1440000,1}

local x990011_g_duiyin = {1,2,2,3,3,2,4}

local x990011_g_EightXinFa = {71,72,73,74,75,76,77,78,79,80,88,96,103,104,112,120,128}


--===============================================
-- OnLoad()
--===============================================
function ActionSkillsStudy_PreLoad()

	this:RegisterEvent("TOGLE_SKILLSTUDY");
	this:RegisterEvent("SKILLSTUDY_SUCCEED");
	this:RegisterEvent("UNIT_MONEY");
	this:RegisterEvent("UNIT_EXP");
	this:RegisterEvent("OBJECT_CARED_EVENT");
	this:RegisterEvent("UNIT_LEVEL");
	this:RegisterEvent("MONEYJZ_CHANGE");
	this:RegisterEvent("UI_COMMAND");

end

function ActionSkillsStudy_OnLoad()
	XINFA_BUTTONS[1] = ActionSkillsStudy_XinfaSkill_1;
	XINFA_BUTTONS[2] = ActionSkillsStudy_XinfaSkill_2;
	XINFA_BUTTONS[3] = ActionSkillsStudy_XinfaSkill_3;
	XINFA_BUTTONS[4] = ActionSkillsStudy_XinfaSkill_4;
	XINFA_BUTTONS[5] = ActionSkillsStudy_XinfaSkill_5;
	XINFA_BUTTONS[6] = ActionSkillsStudy_XinfaSkill_6;
	XINFA_BUTTONS[7] = ActionSkillsStudy_XinfaSkill_7;
	XINFA_BUTTONS[8] = ActionSkillsStudy_XinfaSkill_8;

	SKILL_BUTTONS[1] = ActionSkillsStudy_ZhaoshiSkill_1;
	SKILL_BUTTONS[2] = ActionSkillsStudy_ZhaoshiSkill_2;
	SKILL_BUTTONS[3] = ActionSkillsStudy_ZhaoshiSkill_3;
	SKILL_BUTTONS[4] = ActionSkillsStudy_ZhaoshiSkill_4;
	SKILL_BUTTONS[5] = ActionSkillsStudy_ZhaoshiSkill_5;

	g_CurSelectButton = 1;
	g_CurSelect = 1;

end

--===============================================
-- ActionSkillsStudy_OnEvent
--===============================================
function ActionSkillsStudy_OnEvent(event)

	if(event == "TOGLE_SKILLSTUDY") then
		--    NPC
		objCared = tonumber(arg0);
		this:CareObject(objCared, 1, "ActionSkillsStudy");

		this:Show();
		ActionSkillsStudy_UpdateFrame();
		ActionSkillsStudy_NpcName:SetText("#gFF0FA0" ..Target:GetXinfaNpcName());

	--   Â    
	elseif(event == "UNIT_MONEY") then
		local nMoneyNow,nGold,nSilverCoin,nCopperCoin = Player:GetData("MONEY");

		ActionSkillsStudy_Currently_Money:SetProperty("MoneyNumber", tostring(nMoneyNow));
	--   Â  xÓ
	elseif (event == "MONEYJZ_CHANGE") then
		ActionSkillsStudy_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	--   Â   é  
	elseif(event == "UNIT_EXP") then

		local nExpNow = Player:GetData("EXP");
		ActionSkillsStudy_CurrentlyExp_Character_Text:SetText("EXP có: " .. tostring(nExpNow));

	-- È   Éý  
	elseif(event == "UNIT_LEVEL") then
		ActionSkillsStudy_UpdateFrame();
	elseif(event == "SKILLSTUDY_SUCCEED") then
		ActionSkillsStudy_UpdateFrame();
	elseif(event == "UI_COMMAND" and tonumber(arg0) == 201812202) then
		ActionSkillsStudy_UpdateFrame();
	elseif (event == "OBJECT_CARED_EVENT") then
		--AxTrace(0, 0, "arg0"..arg0.." arg1"..arg1.." arg2"..arg2);
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--È    ÍNPC   àÀ  óÓÚÒ    àÀ  ò    É  ý  xÔ      
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			this:Hide();

			--È       
			this:CareObject(objCared, 0, "ActionSkillsStudy");
		end

	end
end

--===============================================
-- UpdateFrame
--===============================================
function ActionSkillsStudy_UpdateFrame()

	-- Xinfa
	local i=1;
	local nActionIndex = 0;
	local nPlayerLevel = Player:GetData("LEVEL")
	--        Í  ê
	while i<= XINFA_BUTTONS_NUM do

		local theAction = EnumAction(nActionIndex, "xinfa");
        local XinfaID = LifeAbility:GetLifeAbility_Number(theAction:GetID())
		if (theAction:GetID() == 0) then
			XINFA_BUTTONS[i]:SetActionItem(-1);
			g_XinfaID[i] = -1;
			g_XinfaDefineID[i] = -1;
		else
			XINFA_BUTTONS[i]:SetActionItem(theAction:GetID());
			--  Â Ã     xÓ      ID
			g_XinfaID[i] = theAction:GetID();
			g_XinfaDefineID[i] = theAction:GetDefineID();
			-- È   Í  Ò    20      Ã     Ó               Éý  
			if nPlayerLevel < 20  then
				XINFA_BUTTONS[2]:Disable()
				XINFA_BUTTONS[3]:Disable()
				XINFA_BUTTONS[6]:Disable()
			else
				XINFA_BUTTONS[2]:Enable()
				XINFA_BUTTONS[3]:Enable()
				XINFA_BUTTONS[6]:Enable()
			end
		end
		i = i+1;
		nActionIndex = nActionIndex + 1;
	end

	--Í  ÒÉíÉ     
	local nMoneyNow,nGold,nSilverCoin,nCopperCoin = Player:GetData("MONEY");

	ActionSkillsStudy_Currently_Money:SetProperty("MoneyNumber", tostring(nMoneyNow));
	ActionSkillsStudy_Currently_Jiaozi:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")));
	--ActionSkillsStudy_Icon_Gold_Currently_Text:SetText(tostring(nGold));
	--ActionSkillsStudy_Icon_Silver_Currently_Text:SetText(tostring(nSilverCoin));
	--ActionSkillsStudy_Icon_CopperCoin_Currently_Text:SetText(tostring(nCopperCoin));

	--Í  ÒÒ   È  Ã     é
	local nExpNow = Player:GetData("EXP");
	ActionSkillsStudy_CurrentlyExp_Character_Text:SetText("EXP có: " .. tostring(nExpNow));

	--   Â                    
	ActionSkillsStudy_Xinfa_Clicked(g_CurSelect);
	--   Â  Êô Ô    
	ActionSkillsStudy_UpdateMenPaiText();

end

--===============================================
--          Â    
--===============================================
function ActionSkillsStudy_UpdateSkill( nIndex )

	for i=1, SKILL_BUTTONS_NUM do
		SKILL_BUTTONS[i]:SetActionItem(-1);
		g_SkillID[i] = -1;
	end

		local nSumSkill = GetActionNum("skill");
		local nSkillIndex = 1;

		--AxTrace(0,0,"nSumSkill = ".. nSumSkill);


		for i=1, nSumSkill do
			theAction = EnumAction(i-1, "skill");
			local skillid = theAction:GetDefineID()
			local all = 0
			for a = 820,834 do
				if skillid == a then
					all = 1
				end
			end
			if skillid == 3841 or skillid == 3842 or skillid == 3846 or skillid == 3847 then
				all  = 1
			end
			if skillid == 2926 then
				all  = 1
			end
			local defid = skillid
			if (defid == 3004 or defid == 3005 or defid == 3007 or defid == 3011 or defid == 3013 or defid == 3014 or defid == 3016 or defid == 3017 or defid == 3167 or defid == 3168 or defid == 3172 or defid == 3173 or defid == 3174 or defid == 3175) then all = 1 end	-- 06/12/2026 the kiem Con Lon
			if theAction:GetOwnerXinfa() == g_XinfaID[nIndex] and all ~= 1 and nSkillIndex <= SKILL_BUTTONS_NUM and SKILL_BUTTONS[nSkillIndex] ~= nil then	-- 06/12/2026: Con Lon co tam phap > 5 chieu -> o thu 6 nil = vang game
				SKILL_BUTTONS[nSkillIndex]:SetActionItem(theAction:GetID());
				g_SkillID[nSkillIndex] = theAction:GetID();
				--AxTrace(0,0,"g_SkillID[nSkillIndex] = ".. g_SkillID[nSkillIndex]);
				nSkillIndex = nSkillIndex+1;
			end
		end
end

--===============================================
--    ÂÒ       Í  ê   Ùx 
--===============================================
function ActionSkillsStudy_SkillInfo_Update( SkillID )

	--ActionSkillsStudy_XinfaSkillIcon_Frame:Hide();
	--ActionSkillsStudy_XinfaSkillBKG14:Hide()
	ActionSkillsStudy_XinfaIcon:Hide();
	--ActionSkillsStudy_ZhaoshiSkillIcon_Frame:Show();
	ActionSkillsStudy_SkillIcon:Show();

	ActionSkillsStudy_SkillIcon:SetActionItem( -1 );
	ActionSkillsStudy_SkillIcon:SetActionItem( SkillID );

	if(SkillID == -1)then

		--        
		ActionSkillsStudy_SkillName:SetText("");
		ActionSkillsStudy_SkillLevel:SetText("");
		ActionSkillsStudy_SkillInfo:SetText("");

		return;
	end

	local nSkillId = LifeAbility : GetLifeAbility_Number(SkillID);


	--   Â        
	local szInfo = Player:GetSkillInfo(nSkillId,"explain");
	local szName = Player:GetSkillInfo(nSkillId,"name");
	--local szSkillData = Player:GetSkillInfo(nSkillId,"skilldata");

	ActionSkillsStudy_SkillName:SetText(szName);
	ActionSkillsStudy_SkillLevel:SetText("");
	ActionSkillsStudy_SkillInfo:SetText(szInfo);

end

--===============================================
--    ÂÒ       Í  ê   Ùx 
--===============================================
function ActionSkillsStudy_XinfaInfo_Update( nIndex )--XinfaID

	ActionSkillsStudy_SkillIcon:Hide();
	--ActionSkillsStudy_ZhaoshiSkillIcon_Frame:Hide();
	--ActionSkillsStudy_XinfaSkillBKG14:Hide()
	
	ActionSkillsStudy_XinfaIcon:Show();
	--ActionSkillsStudy_XinfaSkillIcon_Frame:Show();

	ActionSkillsStudy_XinfaIcon:SetActionItem( -1 );
	ActionSkillsStudy_XinfaIcon:SetActionItem( g_XinfaID[nIndex] );

	--   Ã  ÔÚ       È  
	local nXinfaLevel = GetXinfaLevel( g_XinfaDefineID[nIndex] );
--------------------------------
	local lsxinfa = g_XinfaDefineID[nIndex]
	local menpaiID = Player : GetData("MEMPAI");
		
	local axnum = 0
	local check8 = 0
	for i=1,table.getn(x990011_g_EightXinFa) do
	    if x990011_g_EightXinFa[i] == lsxinfa then
			check8 = 1
			break
		end
	end
	if check8 == 0 then
		for i=1,8 do
			if x990011_g_XinFa[menpaiID][i] == lsxinfa then
				axnum = i
				check8 = 2
			end
		end
	end
	local lsMoney = 0
	local lsEXP = 0
	if check8 == 1 then
		lsMoney = x990011_g_jin8[nXinfaLevel];
		lsEXP = x990011_g_exp8[nXinfaLevel];
	elseif check8 == 2 then
		local nzu = x990011_g_duiyin[axnum]
		if nXinfaLevel > 250 then
			nXinfaLevel = 250
		end
		lsMoney = x990011_g_jin[nzu][nXinfaLevel];
		lsEXP = x990011_g_exp[nzu][nXinfaLevel];
	end

	
-------------------------------------


	--   ÃÉý       èÒ       
	local nMoneyNow = lsMoney
	--   ÃÉý       èÒ      é
	local nExp = lsEXP

	if nMoneyNow < 0 then
		nMoneyNow = 0
	end

	if nExp < 0 then
		nExp = 0
	end
	--ActionSkillsStudy_Demand_Money:SetProperty("MoneyNumber", tostring(nMoneyNow));
	ActionSkillsStudy_Demand_Jiaozi:SetProperty("MoneyNumber", tostring(nMoneyNow));
	ActionSkillsStudy_DemandExp_Character_Text:SetText("EXP c n:" .. tostring(nExp));

end

--===============================================
-- Í  Ò ã         ìÓ 
--===============================================
function ActionSkillsStudy_UpLevel_Clicked()
	if (g_CurSelect < 1  or  g_CurSelect > XINFA_BUTTONS_NUM) then
		return;
		-- èÒ ÌáÊ     Éý      
	end

    if g_CheckTimer ~= 0 then
		PushDebugMessage( "Các hÕ b¤m quá nhanh! Không th¬ tiªp tøc h÷c tâm pháp!" );
		return
	end
	SetTimer("ActionSkillsStudy","ActionSkillsStudy_TimerProc()", 600)
	if g_CurSelect == 8 then
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("AddXinFa_Eight");
			Set_XSCRIPT_ScriptID(990011);
			Set_XSCRIPT_Parameter(0,g_XinfaDefineID[g_CurSelect]);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	else
		Clear_XSCRIPT();
			Set_XSCRIPT_Function_Name("AddXinFa");
			Set_XSCRIPT_ScriptID(990011);
			Set_XSCRIPT_Parameter(0,g_XinfaDefineID[g_CurSelect]);
			Set_XSCRIPT_ParamCount(1);
		Send_XSCRIPT();
	end
end


function ActionSkillsStudy_TimerProc()
	KillTimer("ActionSkillsStudy_TimerProc()");
	g_CheckTimer = 0
end
--===============================================
--     Ò       Í  ê
--===============================================
function ActionSkillsStudy_Xinfa_Clicked(nIndex)

	--AxTrace(0, 0, "ActionSkillsStudy_Xinfa_Clicked " ..nIndex );
	-- Êý Ý   ý          
	if(nIndex < 1 or nIndex > XINFA_BUTTONS_NUM) then
		return;
	end

	if g_XinfaID[nIndex] == -1 then
		return
	end

	local i = 1;
	for i=1, XINFA_BUTTONS_NUM do
		if(i==nIndex) then
			XINFA_BUTTONS[i]:SetPushed(1);
		else
			XINFA_BUTTONS[i]:SetPushed(0);
		end
	end

	local i = 1;
	for i=1, SKILL_BUTTONS_NUM do
		SKILL_BUTTONS[i]:SetPushed(0);
	end

	local nXinfaId = LifeAbility : GetLifeAbility_Number(g_XinfaID[nIndex]);

	--   Â        Ã 
	local strName = Player:GetXinfaInfo(nXinfaId,"name");
	local nLevel= Player:GetXinfaInfo(nXinfaId,"level");
	local strInfo = Player:GetXinfaInfo(nXinfaId,"explain");

	ActionSkillsStudy_SkillName:SetText(strName);
	ActionSkillsStudy_SkillLevel:SetText("C¤p hi®n tÕi: ".. nLevel);
	ActionSkillsStudy_SkillInfo:SetText(strInfo);

	--   Â    
	ActionSkillsStudy_UpdateSkill( nIndex );

	--   Â  Ã  ÚÈÝ
	ActionSkillsStudy_XinfaInfo_Update( nIndex );

	g_CurSelectButton = nIndex;
	g_CurSelect				= nIndex;
end

--===============================================
--     Ò       Í  ê
--===============================================
function ActionSkillsStudy_Skill_Clicked(nIndex)

	local i = 1;
	for i=1, SKILL_BUTTONS_NUM do
		if(i==nIndex) then
			SKILL_BUTTONS[i]:SetPushed(1);
		else
			SKILL_BUTTONS[i]:SetPushed(0);
		end
	end

	--AxTrace(0, 0, "ActionSkillsStudy_Skill_Clicked  " ..nIndex );
	if(nIndex < 1 or nIndex > SKILL_BUTTONS_NUM) then
		return;
	end

	g_CurSelectButton = nIndex + XINFA_BUTTONS_NUM;

	--   Â  Ã  ÚÈÝ
	ActionSkillsStudy_SkillInfo_Update( g_SkillID[nIndex] )

end


--===============================================
-- Close
--===============================================
function ActionSkillsStudy_Close_Cilcked()
	this:Hide()
	--È       
	this:CareObject(objCared, 0, "ActionSkillsStudy");

end


function ActionSkillsStudy_ClearStaticImage()
	ActionSkillsStudy_MenPai_ICON : SetProperty("Tooltip", "");
	ActionSkillsStudy_MenPai_ICON : SetProperty("Image","");
end

function ActionSkillsStudy_UpdateMenPaiText()
	local menpaiID = Player : GetData("MEMPAI");
	if menpaiID ~= nil and menpaiID >= 0 and menpaiID <= 16 then
		local	str = GetDictionaryString( "MPZSX_20071221_0" .. (menpaiID +1) );
		if menpaiID == 10 then
			str = "Mµ Dung"
		elseif menpaiID == 11 then
			str = "Ðß¶ng Môn"
		elseif menpaiID == 12 then
			str = "QuÖ C¯c"
		elseif menpaiID == 13 then
			str = "Ðào Hoa Ðäo"
		elseif menpaiID == 14 then
			str = "Tuy®t Tình C¯c"
		elseif menpaiID == 15 then
			str = "Ác Nhân C¯c"
		elseif menpaiID == 16 then
			str = "Côn Lôn"
		end
		ActionSkillsStudy_MenPai_Attr_Intro : SetText("#Y" .. str);
		if menpaiID == 14 or menpaiID == 16 then
		ActionSkillsStudy_MenPai_ICON : SetToolTip(MenPai_UsedAttr[menpaiID].Tooltip)
		else
		ActionSkillsStudy_MenPai_ICON : SetToolTip(GetDictionaryString(MenPai_UsedAttr[menpaiID].Tooltip));
		end
		
		ActionSkillsStudy_MenPai_ICON : SetProperty("Image",MenPai_UsedAttr[menpaiID].image);
	end
end
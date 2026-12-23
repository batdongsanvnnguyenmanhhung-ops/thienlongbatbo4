--MisDescBegin
--Mã k¸ch bän
x229015_g_ScriptId = 229015

--Thuµc tính NPC nh§n nhi®m vø
x229015_g_Position_X=100
x229015_g_Position_Z=64
x229015_g_SceneID=532
x229015_g_AccomplishNPC_Name="Ðß¶ng Thanh Thu"

--Nhi®m vø tiên quyªt
--g_MissionIdPre =

--Møc tiêu nhi®m vønpc
x229015_g_Name	= "Ðß¶ng Thanh Thu"

--Mã nhi®m vø
x229015_g_MissionId = 1300

--Phân loÕi nhi®m vø
x229015_g_MissionKind = 85

--C¤p nhi®m vø
x229015_g_MissionLevel = 10000

--Là nhi®m vø tinh huynh?
x229015_g_IfMissionElite = 0

--Dß¾i ðây là các nµi dung hi¬n th¸ ðµng, dùng ð¬ hi¬n th¸ ðµng tình trÕng nhi®m vø trong danh sách nhi®m vø **********************
--Nhi®m vø ðã hoàn thành chßa?
x229015_g_IsMissionOkFail = 0		--V¸ trí thÑ 0 cüa biªn

--Trên ðây là ðµng thái **************************************************************

--Biªn s¯ nhi®m vø v¸ trí thÑ nh¤t dùng ð¬ lßu mã k¸ch bän nh§n ðßþc ngçu nhiên

--Mô tä nhi®m vø
x229015_g_MissionName="Sß môn nhi®m vø"
x229015_g_MissionInfo=""  --Mô tä nhi®m vø
x229015_g_MissionTarget = "%f"
x229015_g_ContinueInfo="Làm không t°i"		--Hµi thoÕi NPC khi nhi®m vø chßa hoàn thành
x229015_g_MissionComplete="Vi®c ta giao cho các hÕ ðã làm xong chßa?"					--L¶i NPC khi hoàn thành nhi®m vø
x229015_g_MissionRound=17
x229015_g_DoubleExp = 48
x229015_g_AccomplishCircumstance = 1

x229015_g_ShimenTypeIndex = 1                                                  
x229015_g_Parameter_Kill_AllRandom={{id=7,numa=3,numb=3,bytenuma=0,bytenumb=1}}
x229015_g_Parameter_Item_IDRandom={{id=6,num=5}}                               
x229015_g_NpcIdIndicator={{key=2,npcIdIndex=5},{key=9,npcIdIndex=7}}                              

--Dùng ð¬ lßu dæ li®u ð¸nh dÕng chu²i
x229015_g_FormatList = {
								"Ðã lâu không g£p #R%n#W, ta r¤t nh¾ ngß¶i ðó. #G%s#W này là chút tâm ý cüa ta, phi«n các hÕ mang ðªn t£ng.#r #e00f000 Gþi ý nhö:#e000000#r các hÕ có th¬ ðªn Ðß¶ng Gia Bäo tìm #RÐß¶ng Dß Thành#W#{_INFOAIM126,68,615,Ðß¶ng Dß Thành}, nh¶ ngß¶i ðó ðßa các hÕ ðªn các thành l¾n. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RÐß¶ng Thanh Thu#W#{_INFOAIM100,64,615,Ðß¶ng Thanh Thu} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"#G%i#W cüa ta sao lÕi không th¤y ðâu? Nªu các hÕ giúp ta tìm lÕi, ta s¨ không bÕc ðãi các hÕ.#r #e00f000 Gþi ý nhö:#e000000#r các hÕ có th¬ ðªn Ðß¶ng Gia Bäo tìm #RÐß¶ng Dß Thành#W#{_INFOAIM126,68,615,Ðß¶ng Dß Thành}, nh¶ ngß¶i ðó ðßa các hÕ ðªn các thành l¾n. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RÐß¶ng Thanh Thu#W#{_INFOAIM100,64,615,Ðß¶ng Thanh Thu} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"#G%n#W làm ði«u phi pháp, ta có lòng mu¯n dÕy cho mµt bài h÷c, tiªc là không có th¶i gian, các hÕ có th¬ làm thay ta không?#r #e00f000 Gþi ý nhö:#e000000#r các hÕ có th¬ ðªn Ðß¶ng Gia Bäo tìm #RÐß¶ng Dß Thành#W#{_INFOAIM126,68,615,Ðß¶ng Dß Thành}, nh¶ ngß¶i ðó ðßa các hÕ ðªn các thành l¾n. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RÐß¶ng Thanh Thu#W#{_INFOAIM100,64,615,Ðß¶ng Thanh Thu} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"Ðß¶ng Gia Bäo v×a ð£t vài tòa #YVân Lô#W ð¬ thu gom Hàn Tuyªt Ðoán ThÕch. Xin các hÕ ðªn #G%s#W, tìm #Y%s#W, dùng #R%s#W m· cØa lò ð¬ ð® tØ Ðß¶ng Môn bö ðoán thÕch vào.#r #e00f000 Gþi ý nhö:#e000000#r Khi ðªn g¥n Vân Lô c¥n m·, ¤n #GAlt+A#W m· túi ð°, b¤m trang #G'Nhi®m vø'#W ð¬ m· túi ð° nhi®m vø, nh¤p chuµt phäi vào #YKim Thßþc#W là m· ðßþc lò.#r#{SMRW_090206_01}",
								"Xin các hÕ ði tìm #R%s#W, ngß¶i ðó s¨ ðßa các hÕ ði khiêu chiªn #G%s#W.#r #e00f000 Gþi ý nhö:#e000000#r Chß·ng môn Ðß¶ng NhÕc Thiên ðang · Ðß¶ng Gia Bäo#{_INFOAIM66,30,615,Ðß¶ng NhÕc Thiên}.#r#{SMRW_090206_01}",
								"Nh¶ các hÕ b¡t giúp ta mµt con %pÐªn.#B#r #e00f000 Gþi ý nhö :#e000000#r #G Vân Hàm Nhi · LÕc Dß½ng thành #{_INFOAIM275,293,0,Vân Hàm Nhi} có th¬ ðßa các hÕ ðªn Huy«n Vû Ðäo, Mà Huy«n Vû Ðäo có mµt con ðß¶ng nhö thông ðªn Thánh Thú S½n . các hÕ có th¬ · Huy«n Vû Ðäo ho£c Thánh Thú S½n b¡t thÑ ta c¥n Trân thú .#r#{SMRW_090206_01}",
								"Ð¬ ðúc ám khí l×ng danh võ lâm cüa Ðß¶ng Môn, xin các hÕ ði quanh Ðß¶ng Gia Bäo thu th§p 5 cái #G%s#W giao cho ta!#r #e00f000 Gþi ý nhö:#e000000#r các hÕ có th¬ tìm ch¤m chï th¸ màu vàng trên bän ð° nhö · góc phäi trên màn hình. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RÐß¶ng Thanh Thu#W#{_INFOAIM100,64,615,Ðß¶ng Thanh Thu} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"Hãy ðßa cho #R%s#W mµt #G%i#W, xong vi®c ta s¨ trä công cho các hÕ!#r #e00f000 Gþi ý nhö:#e000000#r Ðß¶ng Nhßþc H« ðang · Ðß¶ng Gia Bäo#{_INFOAIM41,140,615,Ðß¶ng Nhßþc H«}.#r Ðß¶ng Môn Lão Lão ðang · Ðß¶ng Gia Bäo#{_INFOAIM40,142,615,Ðß¶ng Môn Lão Lão}.#r#{SMRW_090206_01}",
								"Ði giªt #G%s%s#W con #G%n#W. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RÐß¶ng Thanh Thu#W#{_INFOAIM100,64,615,Ðß¶ng Thanh Thu} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								}

--Chï møc trong chu²i ð¸nh dÕng, bi¬u th¸ b¡t ð¥u t× 4, s¯ lßþng bit sau ðó tùy thuµc vào Set Mission By Index(...)
x229015_g_StrForePart=4

x229015_g_StrList = {
						"Kim Thßþc",
						"Di­n Võ Trß¶ng",
						"Phong Vû Lâu",
						"Thiên C½ Phß¶ng",
						"Ðß¶ng Gia Nµi Bäo",
						"Ðß¶ng NhÕc Thiên",
						"Di­n Võ Trß¶ng phó bän",
						"Vân Tr¤m Linh",
						"Thanh Ð°ng",
						"Hàn Tuyªt Ðoán ThÕch",
						"Ðß¶ng Nhßþc H«",
						"Ðß¶ng Môn Lão Lão",
						"Dã sinh Sài Miêu",
						"Vân Lô",
						"0",
						"1",
						"2",
						"3",
						"4",
						"5",
						"6",
						"7",
						"8",
						"9",
						}
--MisDescEnd

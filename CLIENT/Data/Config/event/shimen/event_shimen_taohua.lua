--MisDescBegin
--Mã k¸ch bän
x000546_g_ScriptId = 000546

--Thuµc tính NPC nh§n nhi®m vø
x000546_g_Position_X=160
x000546_g_Position_Z=72
x000546_g_SceneID=534
x000546_g_AccomplishNPC_Name="Tiêu Thanh Yªt"

--Nhi®m vø tiên quyªt
--g_MissionIdPre =

--Møc tiêu nhi®m vønpc
x000546_g_Name	= "Tiêu Thanh Yªt"

--Mã nhi®m vø
x000546_g_MissionId = 1915

--Phân loÕi nhi®m vø
x000546_g_MissionKind = 110

--C¤p nhi®m vø
x000546_g_MissionLevel = 10000

--Là nhi®m vø tinh huynh?
x000546_g_IfMissionElite = 0

--Dß¾i ðây là các nµi dung hi¬n th¸ ðµng, dùng ð¬ hi¬n th¸ ðµng tình trÕng nhi®m vø trong danh sách nhi®m vø **********************
--Nhi®m vø ðã hoàn thành chßa?
x000546_g_IsMissionOkFail = 0		--V¸ trí thÑ 0 cüa biªn

--Trên ðây là ðµng thái **************************************************************

--Biªn s¯ nhi®m vø v¸ trí thÑ nh¤t dùng ð¬ lßu mã k¸ch bän nh§n ðßþc ngçu nhiên

--Mô tä nhi®m vø
x000546_g_MissionName="Sß môn nhi®m vø"
x000546_g_MissionInfo=""  --Mô tä nhi®m vø
x000546_g_MissionTarget = "%f"
x000546_g_ContinueInfo="Làm không t°i"		--Hµi thoÕi NPC khi nhi®m vø chßa hoàn thành
x000546_g_MissionComplete="Vi®c ta giao cho các hÕ ðã làm xong chßa?"					--L¶i NPC khi hoàn thành nhi®m vø
x000546_g_MissionRound=17
x000546_g_DoubleExp = 48
x000546_g_AccomplishCircumstance = 1

x000546_g_ShimenTypeIndex = 1                                                  
x000546_g_Parameter_Kill_AllRandom={{id=7,numa=3,numb=3,bytenuma=0,bytenumb=1}}
x000546_g_Parameter_Item_IDRandom={{id=6,num=5}}                               
x000546_g_NpcIdIndicator={{key=2,npcIdIndex=5},{key=9,npcIdIndex=7}}                              

--Dùng ð¬ lßu dæ li®u ð¸nh dÕng chu²i
x000546_g_FormatList = {
								"Ðã lâu không g£p #R%n#W, ta r¤t nh¾ ngß¶i ¤y. #G%s#W này là chút tâm ý cüa Ðào Hoa Ðäo, phi«n các hÕ mang ðªn t£ng giúp ta.#r #e00f000 Gþi ý nhö:#e000000#r các hÕ có th¬ ðªn Nh¤t Vî Hàng tìm #RÐào Ân#W#{_INFOAIM256,169,731,Ðào Ân}, nh¶ ngß¶i ðó ðßa các hÕ ðªn các thành l¾n. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RTiêu Thanh Yªt#W#{_INFOAIM160,72,731,Tiêu Thanh Yªt} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"#G%i#W cüa ta không biªt ðã th¤t lÕc n½i nào. Nªu các hÕ tìm v« giúp ta, ta nh¤t ð¸nh không bÕc ðãi các hÕ.#r #e00f000 Gþi ý nhö:#e000000#r các hÕ có th¬ ðªn Nh¤t Vî Hàng tìm #RÐào Ân#W#{_INFOAIM256,169,731,Ðào Ân}, nh¶ ngß¶i ðó ðßa các hÕ ðªn các thành l¾n. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RTiêu Thanh Yªt#W#{_INFOAIM160,72,731,Tiêu Thanh Yªt} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"#G%n#W làm ði«u x¢ng b§y, ta có lòng mu¯n dÕy cho mµt bài h÷c, tiªc là không có th¶i gian, các hÕ có th¬ làm thay ta không?#r #e00f000 Gþi ý nhö:#e000000#r các hÕ có th¬ ðªn Nh¤t Vî Hàng tìm #RÐào Ân#W#{_INFOAIM256,169,731,Ðào Ân}, nh¶ ngß¶i ðó ðßa các hÕ ðªn các thành l¾n. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RTiêu Thanh Yªt#W#{_INFOAIM160,72,731,Tiêu Thanh Yªt} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"Các thang trì · #Y%s#W là n½i ð® tØ b±n môn ngâm mình luy®n tâm. Xin các hÕ ðªn #G%s#W, räi #R%s#W vào nß¾c cho ð°ng môn cùng dùng.#r #e00f000 Gþi ý nhö:#e000000#r Khi ðªn g¥n thang trì, ¤n #GAlt+A#W m· túi ð°, b¤m trang #G'Nhi®m vø'#W ð¬ m· túi ð° nhi®m vø, nh¤p chuµt phäi vào #YCánh Hoa Ðào#W là ðßþc. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RTiêu Thanh Yªt#W#{_INFOAIM160,72,731,Tiêu Thanh Yªt} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"Xin các hÕ ði tìm #R%s#W, ngß¶i ðó s¨ ðßa các hÕ ði khiêu chiªn #G%s#W.#r #e00f000 Gþi ý nhö:#e000000#r Chß·ng môn #RCh¦m Mµng Quy#W ðang · Ðào Hoa Ðäo#{_INFOAIM160,51,731,Ch¦m Mµng Quy}.#r#{SMRW_090206_01}",
								"Nh¶ các hÕ b¡t giúp ta mµt con %pÐªn.#B#r #e00f000 Gþi ý nhö :#e000000#r #G Vân Hàm Nhi · LÕc Dß½ng thành #{_INFOAIM275,293,0,Vân Hàm Nhi} có th¬ ðßa các hÕ ðªn Huy«n Vû Ðäo, Mà Huy«n Vû Ðäo có mµt con ðß¶ng nhö thông ðªn Thánh Thú S½n . các hÕ có th¬ · Huy«n Vû Ðäo ho£c Thánh Thú S½n b¡t thÑ ta c¥n Trân thú .#r#{SMRW_090206_01}",
								"Xin các hÕ ði quanh Ðào Hoa Ðäo thu th§p 5 cái #G%s#W mang v« cho ta!#r #e00f000 Gþi ý nhö:#e000000#r các hÕ có th¬ tìm ch¤m chï th¸ màu vàng trên bän ð° nhö · góc phäi trên màn hình. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RTiêu Thanh Yªt#W#{_INFOAIM160,72,731,Tiêu Thanh Yªt} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								"Hãy ðßa cho #R%s#W mµt #G%i#W, xong vi®c ta s¨ trä công cho các hÕ!#r #e00f000 Gþi ý nhö:#e000000#r #RTúc H°i Chi#W ðang · Ðào Hoa Ðäo#{_INFOAIM105,73,731,Túc H°i Chi}.#r #RLâm HÕ Phong#W ðang · Ðào Hoa Ðäo#{_INFOAIM108,71,731,Lâm HÕ Phong}.#r#{SMRW_090206_01}",
								"Ði giªt #G%s%s#W con #G%n#W. #r Sau khi xong vi®c, hãy ðªn ch² ngß¶i phát nhi®m vø sß môn #RTiêu Thanh Yªt#W#{_INFOAIM160,72,731,Tiêu Thanh Yªt} ð¬ giao lÕi nhi®m vø.#r#{SMRW_090206_01}",
								}

--Chï møc trong chu²i ð¸nh dÕng, bi¬u th¸ b¡t ð¥u t× 4, s¯ lßþng bit sau ðó tùy thuµc vào Set Mission By Index(...)
x000546_g_StrForePart=4

x000546_g_StrList = {
						"Cánh Hoa Ðào",
						"TrÕm Nhßþc Thüy",
						"Thang Trì s¯ 1",
						"Thang Trì s¯ 2",
						"Thang Trì s¯ 3",
						"Thang Trì s¯ 4",
						"Ch¦m Mµng Quy",
						"Tam Bách Mê Tân",
						"Cành Ðào",
						"Ðào Hoa T¤t La",
						"Bän Chép Truy«n T§p Løc",
						"Túc H°i Chi",
						"Lâm HÕ Phong",
						"Dã sinh Sài Miêu",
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

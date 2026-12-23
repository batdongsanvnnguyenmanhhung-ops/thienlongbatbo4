--**********************************
--Linh Bài h® th¯ng
--Author: Tiêu Dao TØ
--QQ:857904341
--**********************************
local m_EquipBagIndex = -1
local EquipLingPai_SkillQH_Update_AfterQH = -1

local g_ObjCared = -1
local g_UI_Command = 201405044
local g_UI_Command_Refresh = 201406284

local g_RS_UnActived_Image  = "set:CommonFrame25 image:EquipLingPai_Feng"    --- ???

local g_SkillQH_NeedMoney = 100000

local g_MainFram_UnifiedPosition
local RL_Buffer = {
		{0,38877,38878,38879,38880,38881,38882,38883,38884,38885,"Hàn Bång hoá kình","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 200 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 280 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 400 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 560 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 800 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 1100 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 1500 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 2000 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 2600 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hàn Bång hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra bång h® hoá kình, khiªn tñ thân gia tång 200-2000 ði¬m Bång Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{1,38895,38896,38897,38898,38899,38900,38901,38902,38903,"Viêm hoá khí kình","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 200 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 280 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 400 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 560 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 800 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 1100 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 1500 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 2000 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 2600 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Viêm hoá khí kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra höa h® hoá kình, khiªn tñ thân gia tång 200-2000 ð¯t lØa công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{2,38913,38914,38915,38916,38917,38918,38919,38920,38921,"Huy«n pháp hoá kình","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 200 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 280 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 400 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 560 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 800 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 1100 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 1500 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 2000 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 2600 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Huy«n pháp hoá kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra huy«n kª hoá kình, khiªn tñ thân gia tång 200-2000 ði¬m Huy«n Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{3,38931,38932,38933,38934,38935,38936,38937,38938,38939,"Tråm ð¥u ðµc kình","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 200 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 280 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 400 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 560 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 800 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 1100 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 1500 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 2000 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 2600 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tråm ð¥u ðµc kình: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra ðµc kª hoá kình, khiªn tñ thân gia tång 200-2000 ði¬m Ðµc Công ðánh, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{4,38949,38950,38951,38952,38953,38954,38955,38956,38957,"Li­m th¥n ng¡m cänh","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 1% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 1% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 2% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 2% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 4% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 5% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 7% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 10% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 13% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Li­m th¥n ng¡m cänh: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn møc tiêu r½i ch§m lÕi 1%-10% M®nh Trung dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{5,38967,38968,38969,38970,38971,38972,38973,38974,38975,"B¢ng hß ngñ phong","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 1% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 1% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 2% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 2% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 4% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 5% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 7% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 10% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 13% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","B¢ng hß ngñ phong: Khi t¤n công có nh¤t ð¸nh tÖ l® khiªn tñ thân gia tång 1%-10% Thi¬m T¸ dçn, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{6,39173,39174,39175,39176,39177,39178,39179,39180,39181,"TÑ Tßþng v« mµt ·bång","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 3 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 4 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 6 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 7 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 8 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 12 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·bång: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân hoä, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi bång thuµc tính công kích, liên tøc 2-10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{7,39191,39192,39193,39194,39195,39196,39197,39198,39199,"TÑ Tßþng v« mµt ·hoä","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 3 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 4 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 6 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 7 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 8 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 12 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·hoä: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, huy«n, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi hoä thuµc tính công kích, liên tøc 2-10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{8,39209,39210,39211,39212,39213,39214,39215,39216,39217,"TÑ Tßþng v« mµt ·huy«n","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 3 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 4 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 6 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 7 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 8 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 12 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·huy«n: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, ðµc ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi huy«n thuµc tính công kích, liên tøc 2-10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{9,39227,39228,39229,39230,39231,39232,39233,39234,39235,"TÑ Tßþng v« mµt ·ðµc","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 3 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 4 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 6 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 7 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 8 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 12 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","TÑ Tßþng v« mµt ·ðµc: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ tñ thân bång, hoä, huy«n ba loÕi thuµc tính công kích 100% chuy¬n hóa Vi ðµc thuµc tính công kích, liên tøc 2-10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{10,39245,39246,39247,39248,39249,39250,39251,39252,39253,"Khí ð¸nh th¥n nhàn","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 10 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 20 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 30 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 50 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 70 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 90 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 120 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 150 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 200 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí ð¸nh th¥n nhàn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc 10-150 ði¬m hi¬u ý phòng ngñ, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{11,39263,39264,39265,39266,39267,39268,39269,39270,39271,"Lñc phá Càn Khôn","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 3 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 4 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 5 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 6 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 7 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 8 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 9 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 10 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 12 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Lñc phá Càn Khôn: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ v¾i møc tiêu c§p møc tiêu ch², n½i phÕm vi 5 thß¾c nµi, nhi«u nh¤t 3-10 cái ð½n v¸ tÕo thành phÕm vi thß½ng t±n, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{12,39282,39283,39284,39285,39286,39287,39288,39289,39290,"Cß½ng khí hµ th¬","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 3000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 5000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 7000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 10000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 13000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 16000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 20000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 25000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 30000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Cß½ng khí hµ th¬: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ nh§n ðßþc mµt cái có ðßþc 3000-25000huyªt lßþng  hµ thuçn, hµ thuçn 100% tri®t tiêu thß½ng t±n, ðß½ng hµ thuçn hút l¤y thu thß½ng t±n luy kª vßþt qua hµ thuçn huyªt lßþng ho£c liên tøc th¶i gian vßþt qua 10 giây khi s¨ g£p biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{13,39300,39301,39302,39303,39304,39305,39306,39307,39308,"Tän h°n tr§n thu§t","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 1 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 1 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 2 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 2 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 3 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 3 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 4 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 5 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 6 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tän h°n tr§n thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ · møc tiêu v¸ trí sinh thành mµt cái bçy, b¦y r§p 5 giây sau bùng n±, v¾i 1-5 cái ð¯i ð¸ch møc tiêu tÕo thành 2 giây tän công, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{14,39310,39311,39312,39313,39314,39315,39316,39317,39318,"Khí phách hiên ngang","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 30%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 50%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 70%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 90%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 110%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 130%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 150%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 180%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 210%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Khí phách hiên ngang: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc tÑc gi§n t¯c ðµ gia tång 30%-180%, liên tøc 10 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{15,39328,39329,39330,39331,39332,39333,39334,39335,39336,"Th§p tam thái bäo","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 2 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 2. 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 3 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 3. 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 4 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 4. 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 5. 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 6 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Th§p tam thái bäo: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau nh§n ðßþc kh± luy®n trÕng thái, tùy c½ mi­n d¸ch ngoÕi công công kích, nµi công công kích, Bång Công ðánh, Hoä Công ðánh, Huy«n Công ðánh, Ðµc Công ðánh sáu loÕi trung mµt loÕi, liên tøc 2-5. 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{16,39391,39392,39393,39394,39395,39396,39397,39398,39399,"Ðçm máu tàn thß½ng","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 15 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 17 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 19 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 22 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 25 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 28 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 31 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 35 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 40 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Ðçm máu tàn thß½ng: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc không chút máu trÕng thái, m²i giây không chút máu 100 ði¬m, liên tøc 15-35 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{18,39428,39429,39430,39431,39432,39433,39434,39435,39436,"Vu c± kÏ thu§t","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 65 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 60 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 55 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 45 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 40 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 35 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 25 giây nµi chï có th¬ gây ra 1 thÑ","Vu c± kÏ thu§t: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau s¨ møc tiêu biªn thân Vi Phiêu Phiêu Áp, khiªn cho không th¬ công kích, khä b¸ công kích, thØ hi®u quä 30-65 giây nµi chï có th¬ gây ra 1 thÑ"},
		{19,39446,39447,39448,39449,39450,39451,39452,39453,39454,"Hoành hành không c¯ kÜ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 65 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 60 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 55 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 45 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 40 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 35 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 25 giây nµi chï có th¬ gây ra 1 thÑ","Hoành hành không c¯ kÜ: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau tñ thân nh§n ðßþc vô ð¸ch trÕng thái, liên tøc 1 giây, thØ hi®u quä 30-65 giây nµi chï có th¬ gây ra 1 thÑ"},
		{20,39464,39465,39466,39467,39468,39469,39470,39471,39472,"Hß không th¬ b±","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 20%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 25%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 30%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 35%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 40%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 45%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 50%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 55%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 60%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hß không th¬ b±: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu nh§n ðßþc th¬ hß trÕng thái, khiªn cho nh§n ðßþc Tr¸ Li®u kÛ nång hi®u quä r½i ch§m lÕi 20%-55%, liên tøc 5 giây, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{21,39482,39483,39484,39485,39486,39487,39488,39489,39490,"Hoa m¡t th¥n mê","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 28 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 26 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 24 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 22 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 20 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 18 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 16 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 14 giây nµi chï có th¬ gây ra 1 thÑ","Hoa m¡t th¥n mê: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau v¾i møc tiêu tÕo thành 0. 5 giây mê muµi, thØ hi®u quä 16-30 giây nµi chï có th¬ gây ra 1 thÑ"},
		{22,39500,39501,39502,39503,39504,39505,39506,39507,39508,"Tu La lâm thª","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 65 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 60 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 55 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 45 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 40 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 35 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 30 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 25 giây nµi chï có th¬ gây ra 1 thÑ","Tu La lâm thª: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn tñ thân nh§n ðßþc tuy®t sát trÕng thái, khi t¤n công 100%bÕo  ðánh, liên tøc 5 giây ho£c công kích 2 thÑ sau biªn m¤t, thØ hi®u quä 30-65 giây nµi chï có th¬ gây ra 1 thÑ"},
		{23,39518,39519,39520,39521,39522,39523,39524,39525,39526,"Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 2 giây, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 2. 5 giây, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 3 giây, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 3. 5 giây, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 4 giây, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 4. 5 giây, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 5 giây, thØ hi®u quä 50 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 5 giây, thØ hi®u quä 45 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 6 giây, thØ hi®u quä 45 giây nµi chï có th¬ gây ra 1 thÑ","Xoay chuy¬n tr¶i ð¤t thiªu phß½ng pháp: Khi t¤n công có nh¤t ð¸nh tÖ l® gây ra, gây ra sau khiªn møc tiêu không th¬ hß·ng thø h°i huyªt kÛ nång hi®u quä, liên tøc 2-5 giây, thØ hi®u quä 45-50 giây nµi chï có th¬ gây ra 1 thÑ"},
	}
--kh±ng ki®n lßþng biªn ð±i
local m_MainFram
local m_ActionButton_Equip
local m_Button_OK
local m_StaticText_NeedMoney
local m_StaticText_HaveJZ
local m_StaticText_HaveMoney
local m_Text_CurrentSkill
local m_Text_SkillSelInfo
local m_Text_SkillList

function EquipLingPai_SkillQH_PreLoad( )

	this:RegisterEvent("UI_COMMAND")
	this:RegisterEvent("RL_SKILL_PUTIN_EQUIP")
	this:RegisterEvent("RL_SKILL_PACKET_RCLICK")
	this:RegisterEvent("RL_SKILL_REMOVE_EQUIP")
	this:RegisterEvent("UNIT_MONEY",false)
	this:RegisterEvent("MONEYJZ_CHANGE",false)

	this:RegisterEvent("HIDE_ON_SCENE_TRANSED",false);
	this:RegisterEvent("ADJEST_UI_POS",false)
	this:RegisterEvent("VIEW_RESOLUTION_CHANGED",false)
	
end

function EquipLingPai_SkillQH_OnLoad( )

	g_RS_UnActived_Image  = "set:WM_MainFrame09 image:EquipLingPai_Feng"    --- ???
	
	m_MainFram = EquipLingPai_SkillQH_Frame
	m_ActionButton_Equip = EquipLingPai_SkillQH_InputIcon
	m_Button_OK = EquipLingPai_SkillQH_OK
	
	m_StaticText_NeedMoney =  EquipLingPai_SkillQH_WantNum
	m_StaticText_HaveJZ =  EquipLingPai_SkillQH_HaveNum
	m_StaticText_HaveMoney =  EquipLingPai_SkillQH_HaveGoldNum
	
	m_Text_CurrentSkill = EquipLingPai_SkillQH_CurrentSkillNameText

	m_Text_SkillSelInfo = EquipLingPai_SkillQH_NameShuomingText
	m_Text_SkillList = EquipLingPai_SkillQH_SkillZiKuang
	
	g_MainFram_UnifiedPosition = m_MainFram:GetProperty( "UnifiedPosition" )

end

function EquipLingPai_SkillQH_OnEvent( event )

	if ( event == "UI_COMMAND" ) and tonumber( arg0 ) == g_UI_Command then
		EquipLingPai_SkillQH_Init()
		this:Show()
		g_ObjCared = -1
		local nServerID = Get_XParam_INT( 0 )
		g_ObjCared = DataPool : GetNPCIDByServerID( nServerID )
		if g_ObjCared == -1 then
			return
		end
		this:CareObject( g_ObjCared, 1)
		return
	end
	
	if ( event == "UI_COMMAND" ) and tonumber( arg0 ) == g_UI_Command_Refresh and this:IsVisible() then
		
		EquipLingPai_SkillQH_Update_AfterQH()
		return
		
	end
	
	if (event == "RL_SKILL_PUTIN_EQUIP"  and this:IsVisible()) then
		if arg0 ~= nil then
			EquipLingPai_SkillQH_OnItemDragedDropFromBag( tonumber(arg0)  )
		end
		return
	end
	
	if (event == "UI_COMMAND" and tonumber(arg0) == 201401111 and this:IsVisible()) then
		if arg1 ~= nil  then
			EquipLingPai_SkillQH_OnBagItemRClicked( tonumber(arg1)  )
		end
		return
	end 
	
	if (event == "RL_SKILL_REMOVE_EQUIP"  and this:IsVisible()) then
		EquipLingPai_SkillQH_OnItemDragedDropAway()
		return
	end 

	if event == "HIDE_ON_SCENE_TRANSED"  then
        EquipLingPai_SkillQH_CleanUp()
		this:Hide()
		return
	end
	
	if (event == "ADJEST_UI_POS" ) then
		EquipLingPai_SkillQH_On_ResetPos()
		return
	end
	
	if (event == "VIEW_RESOLUTION_CHANGED") then
		EquipLingPai_SkillQH_On_ResetPos()
		return
	end
	
	if (event == "UNIT_MONEY") then
		m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
		return
	end
	
	if (event == "MONEYJZ_CHANGE") then
		m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
		return
	end
	if (event == "UI_COMMAND" and tonumber(arg0) == 2019050802 and this:IsVisible()) then
		EquipLingPai_SkillQH_Refresh()	
		return
	end
	
end

--Windowthanh Không
function EquipLingPai_SkillQH_CleanUp()
	
	m_ActionButton_Equip:SetActionItem(-1)
	
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	m_EquipBagIndex = -1

	m_Text_SkillList:ClearListBox()

	m_Text_CurrentSkill:SetText("")
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	m_Button_OK:Disable()

end

function Lua_GetRlBuffFromTable_Super(nSign,nStarLevel)
	local nSignTable = {["A"] = 0,	["B"] = 1,	["C"] = 2,	["D"] = 3,	["E"] = 4,	["F"] = 5,	["G"] = 6,	["H"] = 7,	["I"] = 8,	["J"] = 9,	["K"] = 10,	["L"] = 11,	["M"] = 12,	["N"] = 13,	["O"] = 14,	["P"] = 15,	["Q"] = 16,	["R"] = 17,	["S"] = 18,	["T"] = 19,	["U"] = 20,	["V"] = 21,	["W"] = 22,	["X"] = 23}
	if nSignTable[nSign] == nil then
		nSignTable[nSign] = 0
	end
	local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable(nSignTable[nSign],nStarLevel)
	return nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString
end

function Lua_GetRlBuffFromTable(nIndex,nStarLevel)
	local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = 0,0,"",""
	nBuffGroupID = nIndex + 1
	nSaveFlag = RL_Buffer[nBuffGroupID][1 + nStarLevel]
	nBuffName = RL_Buffer[nBuffGroupID][11]
	if nStarLevel == 0 then
		nBuffBaseString = RL_Buffer[nBuffGroupID][21]
	else
		nBuffBaseString = RL_Buffer[nBuffGroupID][11 + nStarLevel]
	end
	--RL_Buffer
	return nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString
end

--Windowtr¸ li®u cam ch¸u trÕng thái
function EquipLingPai_SkillQH_Init()
	
	EquipLingPai_SkillQH_CleanUp()
	
	m_StaticText_HaveMoney:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY")))
	m_StaticText_HaveJZ:SetProperty("MoneyNumber", tostring(Player:GetData("MONEY_JZ")))
	
	local allBuffNum = table.getn(RL_Buffer)
	for i = 1 , allBuffNum do
		
		local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable(  i - 1 , 0 )
		local ret  = 0--DataPool:Lua_IsHumanLearnedRlSkill(nSaveFlag)
		if ret == 1 or nBuffGroupID <= 6 then
		
			m_Text_SkillList:AddItem(nBuffName, i - 1)
		else
			
			m_Text_SkillList:AddItem(nBuffName.."#{BHZB_140521_226}", i - 1)
		end
	end

	if allBuffNum > 0 then
		m_Text_SkillList:SetItemSelect(0)
	end
	
end

function EquipLingPai_SkillQH_NoEqup()

	m_ActionButton_Equip:SetActionItem(-1)
	
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	m_EquipBagIndex = -1

	m_Text_CurrentSkill:SetText("")
	m_StaticText_NeedMoney:SetProperty("MoneyNumber", "0")
	m_Button_OK:Disable()
	
	local nSelIdx = m_Text_SkillList:GetFirstSelectItem()
	local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable( nSelIdx , 0)
	m_Text_SkillSelInfo:SetText(nBuffBaseString)
	
end
--näy sinh cái m¾i m£t biên
function EquipLingPai_SkillQH_Refresh()
	
	if m_EquipBagIndex == -1 then
	
		EquipLingPai_SkillQH_NoEqup()
		return
		
	end
	
	local theAction = EnumAction(m_EquipBagIndex, "packageitem")
	if theAction:GetID() == 0 then
		
		EquipLingPai_SkillQH_NoEqup()
		return
		
	end
	
	m_ActionButton_Equip:SetActionItem(theAction:GetID())
	LifeAbility : Lock_Packet_Item(m_EquipBagIndex,1)
	
	local nGrade = math.mod(PlayerPackage:GetItemTableIndex(m_EquipBagIndex),10)
	local g_RS_EquipData = PlayerPackage:GetAuthorInfoCreator(m_EquipBagIndex)
	if g_RS_EquipData == nil then
		m_Text_CurrentSkill:SetText("#{BHZB_140521_188}")
		return
	end
	local nLP_Pos1,nLP_Pos2,nStarNum,nGemData,nExAttr,nSkill = string.find(g_RS_EquipData,"&LP(%w)(%w%w%w%w%w%w%w%w%w%w%w%w)(%w%w%w%w%w%w)(%w)")
	if nLP_Pos1 == nil or nLP_Pos2 == nil then
		m_Text_CurrentSkill:SetText("#{BHZB_140521_188}")
	end
	if nSkill == "0" then
		m_Text_CurrentSkill:SetText("#{BHZB_140521_188}")
	end
	local nBuffGroupID,_,nBuffName = Lua_GetRlBuffFromTable_Super( nSkill,0)
	
	if nGrade ~= 5 then
		m_Text_CurrentSkill:SetText("#{BHZB_140521_188}")
	else
		m_Text_CurrentSkill:SetText(nBuffName)
	end
	
	local nSelIdx = m_Text_SkillList:GetFirstSelectItem()
	if nSelIdx ~= -1 then
		m_Button_OK:Enable()
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", tostring(g_SkillQH_NeedMoney))
		
		local nStarLevel , nStarEffect , strSuccess , nMustSuccessTry ,nNextStarLevel , nNextStarEffect  = Lua_GetBagItemRl_StarInfo(m_EquipBagIndex)
		
		if nStarLevel ~= nil  then	
			
			local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable( nSelIdx , nStarLevel)
			m_Text_SkillSelInfo:SetText(nBuffBaseString)
			
		else
			
			local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable( nSelIdx , 0)
			m_Text_SkillSelInfo:SetText(nBuffBaseString)
			
		end
	end
	
end

--theo tay nãi tha túm ðªn UI
function EquipLingPai_SkillQH_OnItemDragedDropFromBag( iBagIndex )
	
	--hay không nªu nhß bài
	if LifeAbility:Get_Equip_Point(iBagIndex) ~= 10 then
		PushDebugMessage("#{BHZB_140521_69}")	
		return
	end
	
	--phóng thích nguyên lai trang b¸
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	EquipLingPai_SkillQH_NoEqup()
	m_EquipBagIndex = iBagIndex
	--näy sinh cái m¾i m£t biên
	EquipLingPai_SkillQH_Refresh()
	
end

--theo tay nãi nµi hæu ki®n ði¬m ðánh
function EquipLingPai_SkillQH_OnBagItemRClicked( iBagIndex )
	
	--hay không nªu nhß bài
	if LifeAbility:Get_Equip_Point(iBagIndex) ~= 10 then
		PushDebugMessage("#{BHZB_140521_69}")	
		return
	end

	--phóng thích nguyên lai trang b¸
	if m_EquipBagIndex ~= -1 then
		LifeAbility : Lock_Packet_Item(m_EquipBagIndex,0)
	end

	EquipLingPai_SkillQH_NoEqup()
	m_EquipBagIndex = iBagIndex
	--näy sinh cái m¾i m£t biên
	EquipLingPai_SkillQH_Refresh()

end

--theo ActionItemtha túm ðªn Window· ngoài
function EquipLingPai_SkillQH_OnItemDragedDropAway(  )
	
	EquipLingPai_SkillQH_NoEqup()

end

--hæu ki®n ðan ðánh ActionItem
function EquipLingPai_SkillQH_OnActionItemRClicked(  )
	
	EquipLingPai_SkillQH_NoEqup()

end

function EquipLingPai_SkillQH_OnSelectedChange()
	
	local nSelIdx = m_Text_SkillList:GetFirstSelectItem()
	
	if m_EquipBagIndex ~= -1 then
		
		m_Button_OK:Enable()
		m_StaticText_NeedMoney:SetProperty("MoneyNumber", tostring(g_SkillQH_NeedMoney))
		
		local nStarLevel , nStarEffect , strSuccess , nMustSuccessTry ,nNextStarLevel , nNextStarEffect  = Lua_GetBagItemRl_StarInfo(m_EquipBagIndex)
		
		if nStarLevel ~= nil  then	
			
			local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable( nSelIdx , nStarLevel)
			m_Text_SkillSelInfo:SetText(nBuffBaseString)
			
		else
			
			local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable( nSelIdx , 0)
			m_Text_SkillSelInfo:SetText(nBuffBaseString)
			
		end
	else
		
		local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable( nSelIdx , 0)
		m_Text_SkillSelInfo:SetText(nBuffBaseString)
	
	end
	
end

--ði¬m ðánh OK
function EquipLingPai_SkillQH_OnOkClicked(  )

	local nSelIdx = m_Text_SkillList:GetFirstSelectItem()
	if nSelIdx == -1 then
		PushDebugMessage("#{BHZB_140521_205} ")		
		return
	end
	
	if m_EquipBagIndex == -1 then
		return
	end
	
	local nGrade = math.mod(PlayerPackage:GetItemTableIndex(m_EquipBagIndex),10)
	if nGrade ~= 5 then
		PushDebugMessage("#{BHZB_140521_223}")	
		return
	end
	
	local nBuffGroupID , nSaveFlag , nBuffName , nBuffBaseString = Lua_GetRlBuffFromTable( nSelIdx , 0 )
	
	-- Clear_XSCRIPT();
		-- Set_XSCRIPT_Function_Name( "XYJCall" );
		-- Set_XSCRIPT_ScriptID( 990000 );
		-- Set_XSCRIPT_Parameter( 0, 1043);  
		-- Set_XSCRIPT_Parameter( 1, m_EquipBagIndex);        
		-- Set_XSCRIPT_Parameter( 2, nBuffGroupID);        
		-- Set_XSCRIPT_ParamCount( 3 );
	-- Send_XSCRIPT();	
	
	Clear_XSCRIPT();
		Set_XSCRIPT_Function_Name( "RL_SwitchSkill" );
		Set_XSCRIPT_ScriptID( 880010 );
		Set_XSCRIPT_Parameter( 0, m_EquipBagIndex);        
		Set_XSCRIPT_Parameter( 1, nBuffGroupID);        
		Set_XSCRIPT_ParamCount( 2 );
	Send_XSCRIPT();	
	return

end

--ði¬m ðánh Cancel
function EquipLingPai_SkillQH_OnCancelClicked(  )

	EquipLingPai_SkillQH_CleanUp()
	this:Hide()

end

--ði¬m ðánh"X"
function EquipLingPai_SkillQH_OnCloseClicked(  )

	EquipLingPai_SkillQH_CleanUp()
	this:Hide()
	
end

function EquipLingPai_SkillQH_OnHiden(  )

	EquipLingPai_SkillQH_CleanUp()
	
end

function EquipLingPai_SkillQH_On_ResetPos()

	m_MainFram:SetProperty( "UnifiedPosition", g_MainFram_UnifiedPosition )
	
end

function EquipLingPai_SkillQH_Update_AfterQH()
	
	local nEquipBagIndex = m_EquipBagIndex
	EquipLingPai_SkillQH_NoEqup()
		
	m_EquipBagIndex = nEquipBagIndex
	EquipLingPai_SkillQH_Refresh()
	
end
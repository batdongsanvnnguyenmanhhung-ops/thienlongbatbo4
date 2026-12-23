-- chinh hæu ngôi cao : Tuyên b¯ tin tÑc, quän lý tin tÑc, huÖ bö tin tÑc ch¶ lña ch÷n m£t biên  cuiyinjie 2008. 10. 23

local g_strWndName = "ZhengyouInfoFabu";

local g_dlgctrls = {}; --????

-- ð¯i thoÕi khuông ch÷n hÕng
local dlgoptions = { "fabu",  "chexiao", "guanli",};

-- ð¯i thoÕi khuông tiêu ð«
local strDlgCaptions = {"#{ZYPT_081103_056}", "#{ZYPT_081103_067}", "#{ZYPT_081103_072}"}; --{"Tuyên b¯ tin tÑc", "HuÖ bö tin tÑc", "Quän lý tin tÑc",};

-- ð¯i thoÕi khuông nêu lên vån bän
local strDlgText = {
	"#{ZYPT_081103_057}", --"Xin lña ch÷n các hÕ phäi tuyên b¯ loÕi hình:                (chú ý: Cùng loÕi hình tin tÑc · cùng th¶i gian nµi chï có th¬ tuyên b¯ mµt cái. )",
	"#{ZYPT_081103_102}",--"Xin lña ch÷n các hÕ phäi huÖ bö tin tÑc loÕi hình:",
	"#{ZYPT_081103_103}",--"Xin lña ch÷n các hÕ mu¯n xen vào ð¬ ý tin tÑc loÕi hình:",
};

-- trß¾c m£t thao tác trÕng thái
local g_OperationStatus = 4;     -- ??PlayerZhengyouPT.lua????????????

-- trß¾c m£t lña ch÷n loÕi hình
local g_curSelType = 1;

function ZhengyouInfoFabu_PreLoad()
	this:RegisterEvent("OPEN_WINDOW");
	this:RegisterEvent("CLOSE_WINDOW");
end

function ZhengyouInfoFabu_OnLoad()
   Initg_dlgctrls();
   g_dlgctrls.OptBtns[1]:SetCheck(1);
   --<Property Name="AlwaysOnTop" Value="True" />
   ZhengyouInfoFabu_Frame:SetProperty("AlwaysOnTop","True");
end

function Initg_dlgctrls()
   g_dlgctrls = {
		Caption = ZhengyouInfoFabu_DragTitle,
		DlgText = ZhengyouInfoFabuTishi,
		OptBtns = {
		                ZhengyouInfoFabu_BtnCheck_Type1,
		                ZhengyouInfoFabu_BtnCheck_Type2,
		                ZhengyouInfoFabu_BtnCheck_Type3,
		                ZhengyouInfoFabu_BtnCheck_Type4,
				  },
   };
end

function ZhengyouInfoFabu_OnEvent(event)

	if(event == "OPEN_WINDOW") then
		ZhengyouInfoFabu_OnOpen( arg0 );

	elseif(event == "CLOSE_WINDOW") then
		if( arg0 == "ZhengyouInfoFabu") then
			this:Hide();
		end	
	end

end

function ZhengyouInfoFabu_GetSelectFriendType()
  local i = 1;
  for i = 1, 4 do
    if ( 1 == g_dlgctrls.OptBtns[i]:GetCheck() ) then
      return i;
		end
  end
  return 0;
end

function ZhengyouInfoFabu_Choose_Click()
 
	-- gæi ði cø th¬ tu¥n tra thïnh c¥u
	local curSel = ZhengyouInfoFabu_GetSelectFriendType();
	if ( 0 == curSel ) then
	   PushDebugMessage("#{ZYPT_081103_104}"); --("Xin lña ch÷n chinh hæu loÕi hình");
	   return;
	end
    g_curSelType = curSel;

	-- tuyên b¯, quän lý, huÖ bö ð«u phäi Kinh phøc vø khí nghi®m chÑng
	FindFriendQuery(g_OperationStatus, g_curSelType);
	
	this:Hide();
end

-- chú ý: Chï có cØa s± danh phù hþp m¾i là này cØa s±, cho nên cam ch¸u lña ch÷n thÑ nh¤t hÕng phóng tu¥n hoàn lý, phóng bên ngoài hµi làm cho Tá Khai khác cØa s± khi thØ cØa s± cûng lña ch÷n thÑ nh¤t hÕng  
function ZhengyouInfoFabu_OnOpen(strOpt)
	local i = 1;

  for i = 1, 3 do
     if( strOpt == g_strWndName .. "_" .. dlgoptions[i] ) then
     	 CloseWindow("ZhengyouSearch");
     	 CloseWindow("ZhengyouYaoqiu");
     	 CloseWindow("VotedPlayer");
        this:Show();
        g_dlgctrls.Caption:SetText(strDlgCaptions[i]);
        g_dlgctrls.DlgText:SetText(strDlgText[i]);
        g_OperationStatus = i + 3;
        
       -- cam ch¸u lña ch÷n thÑ nh¤t hÕng
  		 for i = 1, 4 do
       	if (1 == i) then
  				g_dlgctrls.OptBtns[i]:SetCheck(1);
		else
	    	g_dlgctrls.OptBtns[i]:SetCheck(0);
		end
  		 end
  		--      
        break;
     end
  end
end


function ZhengyouInfoFabu_Close_Click()
   this:Hide();
end

function ZhengyouInfoFabu_BtnCheck_OnClicked(iType)
   local i = 1;
   for i = 1, 4 do
        if (iType == i) then
   			g_dlgctrls.OptBtns[i]:SetCheck(1);
		else
		    g_dlgctrls.OptBtns[i]:SetCheck(0);
		end
   end
end
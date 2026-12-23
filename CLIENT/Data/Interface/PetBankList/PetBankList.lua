local PET_MAX_NUMBER = 10	--???????? --add by xindefeng
local PETBANK_LIST_CURRENT_SELECT =0 --????????
local PETBAGMAX_CURRNET_SIZE =0 ;--?????????size
local objCared = -1;
local g_nSelect_Index = 0;
local g_PreSelect = -1;
local g_PetIndex  = {};


function PetBankList_PreLoad()
	
	this:RegisterEvent("TOGLE_PETBANK"); --??????????
--	This: RegisterEvent("TOGLE_PETBANK"); --Tá Khai trân thú ngân hàng m£t biên sñ ki®n
	this:RegisterEvent("TOGLE_PETLIST_SELECT_CHNAGE");	
	this:RegisterEvent("TOGLE_PETLIST_PETNUM_CHNAGE");
	this:RegisterEvent("OPEN_WINDOW");
	this:RegisterEvent("UPDATE_PET_PAGE");
	--this: RegisterEvent("TOGLE_GETBANKSIZE_PETBANK"); --ð±i m¾i lña ch÷n sñ ki®n
	this:RegisterEvent("OBJECT_CARED_EVENT",false); --??????

end

function PetBankList_OnLoad()

	for i=1 ,20   do
		g_PetIndex[i] = -1;
	end
	-- g_PetBankList_Frame_UnifiedPosition=PetBankList_Frame:GetProperty("UnifiedPosition");
end

--===============================================
-- OnEvent()
--===============================================
function PetBankList_OnEvent(event)


	-- Tá Khai trân thú li®t bi¬u m£t biên	
	if(event == "TOGLE_PETBANK") then
	local nMaxbagsize = tonumber(arg1)
  	if nMaxbagsize ~= nil and 0 < nMaxbagsize and nMaxbagsize <= 10 then
  	 	 PETBAGMAX_CURRNET_SIZE = nMaxbagsize
		 local petNum =Pet:GetPet_Count()
		 PetBankList_TheHaveList:SetText("#{ZSYH_120503_19}"..petNum.."/"..PETBAGMAX_CURRNET_SIZE) -- "#{ZSYH_120503_19}" ?????
  	end
  	 local openpetbank = tonumber(arg3)
         if openpetbank ~= nil and openpetbank < 1 then
	   return ;
	 end
		if(IsWindowShow("PetBankList")) then
		 return;
		 end
		objCared = Bank:GetNpcId(); --??bank???
		this:CareObject(objCared, 1, "PetBankList");
		this:Show();
		PetBankList_UpdateFrame();
	--	PetBankList_Frame:SetProperty("UnifiedXPosition","{0.0,570}");
	--	PetBankList_Frame:SetProperty("UnifiedYPosition","{0.0,206}");
	elseif ( event == "OPEN_WINDOW" ) then
	   if( arg0 ~= "PetBankList") then
	   	 return;
	   end
		 if(IsWindowShow("PetBankList")) then
		   return;
		 end
		 this:Show();
		 PetBankList_UpdateFrame();
   elseif ( event == "TOGLE_PETLIST_SELECT_CHNAGE" ) then--??????
			 local commandIndex = tonumber(arg0)
			 local nType= tonumber(arg1)
			 if nType~=nil and commandIndex~= nil and 0 <= commandIndex  and nType== 0 then
			 		PETBANK_LIST_CURRENT_SELECT =commandIndex;
			 end
	 elseif ( event == "TOGLE_PETLIST_PETNUM_CHNAGE" ) then--????
	 			PetBankList_UpdateFrame();
	-- ngß¶i ch½i trên ngß¶i trân thú s¯ li®u phát sinh biªn hóa, chính là Trân Thú Xu¤t Chiªn, nghï ng½i, gia tång mµt con trân thú
	elseif ( event == "UPDATE_PET_PAGE" ) then	
	     PetBankList_UpdateFrame()	
   elseif (event == "OBJECT_CARED_EVENT") then
		if(tonumber(arg0) ~= objCared) then
			return;
		end
		--nªu cùng NPCkhoäng cách l¾n h½n nh¤t ð¸nh khoäng cách ho£c là b¸ xóa bö, tñ ðµng ðóng cØa
		if(arg1 == "distance" and tonumber(arg2)>MAX_OBJ_DISTANCE or arg1=="destroy") then
			this:Hide();
			CloseWindow("PetBankMain", true);
			--hüy bö quan tâm
			this:CareObject(objCared, 0, "PetBankList");
		end
	-------------------------------------------------------------------
	end
   
end
-- !!!reloadscript =PetBankList
--===============================================
-- ð±i m¾i m£t biên
--===============================================
function PetBankList_UpdateFrame()
 	
	-- trß¾c thanh l² h±ng hàng ð¥u bi¬u
	PetBankList_List:ClearListBox();
	local PetInListIndex = 0;
	for i=0, PET_MAX_NUMBER-1 do	
	  local szPetName,szOn  = Pet:GetPetList_Appoint(i);
	  local strToolTips = "";
	  if(szPetName ~= "")   then
		if (PlayerPackage:IsPetLock(i) == 1)  then
			  local nUnlockElapsedTime = PlayerPackage:GetPUnlockElapsedTime_Pet(i);
			  if( nUnlockElapsedTime == 0 ) then
				if (Pet : GetIsFighting(i)) then
					  szPetName = "#c808080"..szPetName
				end
			  	szPetName = szPetName.. "#-05";
			  	strToolTips =  "Ðã khóa" ;
			  else
			    if (Pet : GetIsFighting(i)) then
					  szPetName = "#c808080"..szPetName
				end
			  	szPetName = szPetName.. "#-10";
			  	local strLeftTime = g_GetUnlockingStr(nUnlockElapsedTime);			
			  	strToolTips = strLeftTime ;
			  end
			PetBankList_List:AddItem(szPetName, i);
		elseif (szOn ~= "on_packa" ) then
			szPetName = "#c808080" .. szPetName;		-- ????
			PetBankList_List:AddItem(szPetName, i);
		elseif(Pet : GetIsFighting(i)) then
		    szPetName = "#c808080" .. szPetName;		-- ????
			PetBankList_List:AddItem(szPetName, i);
		else
			PetBankList_List:AddItem(szPetName, i);
		 end
				PetBankList_List:SetItemTooltip( PetInListIndex, strToolTips );
				PetInListIndex = PetInListIndex + 1 ;
		end
	end
	local szPetNameChar = Pet:GetPetList_Appoint(g_nSelect_Index);
	if(szPetNameChar ~= "")   then
		PetBankList_List : SetItemSelectByItemID(g_nSelect_Index);
	else
		local nfirstpagpet =Pet: GetFirstPetPosInPag();
	  PetBankList_List : SetItemSelectByItemID(nfirstpagpet);
	  g_nSelect_Index = nfirstpagpet;
	end
	
	local petNum =Pet:GetPet_Count()
	PetBankList_TheHaveList:SetText("#{ZSYH_120503_19}"..petNum.."/"..PETBAGMAX_CURRNET_SIZE) -- "#{ZSYH_120503_19}" ?????
end

--===============================================
-- t°n ngân hàng thao tác
--===============================================
function PetBankList_Refuse_Click()							
	
	if( g_nSelect_Index == -1 )  then
		g_nSelect_Index = PetBankList_List:GetFirstSelectItem();
	end
	if( g_nSelect_Index == -1 )  then
		 PushDebugMessage("#{ZSYH_120503_30}") --?????????
		return;
	end
       
	-- if PlayerPackage:IsPetLock(g_nSelect_Index) == 1 then
	--	 PushDebugMessage("#{Pet_Locked}") --Pet_Locked  trân thú ðã thêm khóa
	--	 return; 
	-- end
	if  -1<g_nSelect_Index  and g_nSelect_Index < PET_MAX_NUMBER then
	 if(IsWindowShow("TargetPet2")) then
	   CloseWindow("TargetPet2", true);
	 end
	  if(IsWindowShow("Pet")) then
	   CloseWindow("Pet", true);
	 end
	
	 Pet:SavePetIntoBank_PetBank(g_nSelect_Index, 1) --0????????
	 local nfirstpagpet = Pet:GetFirstPetPosInPag();
	  PetBankList_List : SetItemSelectByItemID(nfirstpagpet);
	  g_nSelect_Index = nfirstpagpet;
	end
	
end


--===============================================
-- lña ch÷n li®t bi¬u trung trân thú
--===============================================
function PetBankList_List_Selected()
	local Num = PetBankList_List:GetFirstSelectItem();
	if g_nSelect_Index == Num then
		return ;
	end
	g_nSelect_Index =Num
	if  -1<g_nSelect_Index  and g_nSelect_Index < PET_MAX_NUMBER then
		--	Ðem trân thú tay nãi s¯ li®u ð±i m¾i thao tác nói cho ngân hàng
		Pet:PetBank_PetListSelectChange(g_nSelect_Index,1);
	end
end

--===============================================
--cån cÑ lña ch÷n trân thú, bi¬u hi®n tß½ng Ñng k¬ lÕi tin tÑc
--===============================================
function PetBankList_ShowTargetPet()
	
	local nSelect = PetBankList_List:GetFirstSelectItem();
	if( -1 == g_nSelect_Index ) then
		return;
	end
	g_nSelect_Index =nSelect 
	if(IsWindowShow("TargetPet2")) then
	   CloseWindow("TargetPet2", true);
	end
	Pet:ShowBagSelectPet_PetBank(nSelect);
	
end



--================================================
-- tr¸ li®u m£t biên cam ch¸u tß½ng ð¯i v¸ trí
--================================================
function PetBankList_Frame_On_ResetPos()
  --PetBankList_Frame:SetProperty("UnifiedPosition", g_PetBankList_Frame_UnifiedPosition);
end

--ðóng cØa cØa s±
function PetBankList_Close_Click()
  this:Hide()
  this:CareObject(objCared, 0, "PetBankList");
  	 if(IsWindowShow("TargetPet")) then
			CloseWindow("TargetPet", true);
	end
	
	if(IsWindowShow("TargetPet2")) then
			CloseWindow("TargetPet2", true);
	end
	
	if(IsWindowShow("Pet")) then
			CloseWindow("Pet", true);
	end
end

function PetBankList_Choose_Click()
	if( g_nSelect_Index == -1 )  then
			g_nSelect_Index = PetBankList_List:GetFirstSelectItem();
		end
		
		if( g_nSelect_Index == -1 )  then
			 PushDebugMessage("#{ZSYH_120503_30}") --?????????
			return;
		end
	if  -1<g_nSelect_Index  and g_nSelect_Index < PET_MAX_NUMBER then
		if(IsWindowShow("TargetPet2")) then
		  CloseWindow("TargetPet2", true);
		end
		 if(IsWindowShow("Pet")) then
			CloseWindow("Pet", true);
		end
		--if(1~=IsWindowShow("PetBankMain")) then
		 --  PushDebugMessage("trân thú ngân hàng m£t biên ðã ðóng cØa xin ðánh trß¾c khai! ") --Pet_Locked  trân thú ðã thêm khóa	
		  -- return ;
		--end
		Pet:SavePetIntoBank_PetBank(g_nSelect_Index,2,PETBANK_LIST_CURRENT_SELECT); --????????2?????
	end
end



/* sample rows standing in for sasdata.churn */
data churn;
  input churn $ VMail_Plan $ CustServ_Calls Int_l_Plan $;
datalines;
False. no 0 no
False. yes 2 no
False. yes 3 no
False. yes 0 no
False. no 4 no
False. no 0 no
True. no 1 no
True. no 3 no
True. no 6 no
False. no 2 yes
True. no 0 no
False. yes 1 no
False. no 2 no
True. no 5 no
False. no 1 yes
True. no 3 no
False. yes 2 no
True. yes 5 no
False. no 1 no
False. yes 6 no
False. yes 0 no
False. no 4 no
False. no 3 no
False. yes 3 yes
False. yes 4 no
True. no 2 no
False. no 4 no
True. no 6 no
False. yes 2 no
False. yes 3 no
False. no 2 no
False. yes 4 no
False. yes 2 no
True. no 2 no
True. no 3 no
True. no 5 no
False. yes 1 no
True. no 6 no
True. no 5 no
False. no 4 no
;
run;

data churn2;
  set churn;
    if churn="False." then churn_ind=0;
    else churn_ind=1;
    if VMail_Plan='yes' then voiceplan_ind=1;
    else voiceplan_ind=0;
  
   if CustServ_Calls < 2 then Service_cat=0;
     else if  CustServ_Calls < 4 then  Service_cat=1;
      else  Service_cat=2;
  
  if   CustServ_Calls <2 then do;
      cs_temp1=0 ; 
	  cs_temp2=0;
   end;
   else if CustServ_Calls <4 then do;
      cs_temp1=1 ; 
	  cs_temp2=0 ;
   end;
   else do;
      cs_temp1=0 ; 
	  cs_temp2=1 ;
	end;
    if  CustServ_Calls < 4 then Service_ind=0;
    else   Service_ind=1;
    
    if  Int_l_Plan='no' then int_plan_ind=0;
    else  int_plan_ind=1;

run;



 Proc freq data=churn2; 
  table  churn_ind*voiceplan_ind    ;
 
run;


proc logistic data=churn2  descending;
  class  voiceplan_ind(ref='0')/ param=ref ;
  model   churn_ind=voiceplan_ind   ;
quit;


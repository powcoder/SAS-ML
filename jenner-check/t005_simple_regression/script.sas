

/****************************************************************** 
• Name:  
• Purpose: Simple Reg.
• SAS Program: Simple_reg  
• Date:   
• Description:
• Program Dependencies:  
• Data Dependencies:   
 ******************************************************************/


/* sample rows standing in for sasdata.Cereal_ds (rating, sugars) */
data Cereal_ds;
  input rating sugars;
datalines;
54.1 8
64.1 0
54.1 7
49.9 5
47.9 15
47.3 12
46.5 7
52.3 6
59.5 5
42.7 12
53.5 2
40.1 14
65.7 0
56.5 0
58.9 6
59.0 5
47.9 9
53.9 6
49.6 6
59.0 6
44.4 12
46.9 11
52.8 4
46.6 10
;
run;

proc univariate data=Cereal_ds   normal plot;
var  rating  sugars  ;  
run;

proc corr data= Cereal_ds cov;
  var    rating  sugars  ;  
run;

proc reg data=Cereal_ds    ;
     model       rating =sugars     ;    
    OUTPUT OUT=Cereal_reg_out   
         h=Lev cookd=Cereal_cookd  dffits=cereal_dffits;
        
  quit;

proc univariate data= Cereal_reg_out    ;
var  Lev  Cereal_cookd cereal_dffits;  
run;

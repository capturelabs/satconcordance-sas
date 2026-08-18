data ACTtonewSAT1600;
   infile datalines missover;
   input ACT ;
   datalines;
1
46
36
31
34
27
24
28
42
5
;



%Macro act_to_new_sat(var_name,table_name,new_varname);
	proc sql;
	SELECT &var_name,
       CASE &var_name
			WHEN . THEN .
	
			WHEN 36 THEN 1600
			
			WHEN 35 THEN 1570
			
			WHEN 34 THEN 1540
			
			WHEN 33 THEN 1500
			
			WHEN 32 THEN 1470
			
			WHEN 31 THEN 1430
			
			WHEN 30 THEN 1400
			
			WHEN 29 THEN 1360
			
			WHEN 28 THEN 1320
			
			WHEN 27 THEN 1290
			
			WHEN 26 THEN 1260
			
			WHEN 25 THEN 1220
			
			WHEN 24 THEN 1180
			
			WHEN 23 THEN 1140
			
			WHEN 22 THEN 1110
			
			WHEN 21 THEN 1070
			
			WHEN 20 THEN 1030
			
			WHEN 19 THEN 990
			
			WHEN 18 THEN 950
			
			WHEN 17 THEN 910
			
			WHEN 16 THEN 870
			
			WHEN 15 THEN 830
			    
			WHEN 14 THEN 780
			
			WHEN 13 THEN 740
			
			WHEN 12 THEN 680
			
			WHEN 11 THEN 590
		    ELSE .

	   END AS &new_varname
FROM &table_name;
quit;
%mend;

%let var_name=ACT;
%let table_name=ACTtonewSAT1600;
%let new_varname=NEW_SAT;

%act_to_new_sat(&var_name,&table_name,&new_varname)



data SATRnewtooldSATCR;
   infile datalines missover;
   input NEW_SAT ;
   datalines;
12
460
350
312
354
278
240
28
42
5
;

%Macro new_sat_reading_to_old_sat_rd(var_name,table_name,new_varname);
	proc sql;
	SELECT &var_name,
       CASE &var_name

			WHEN . THEN  .
			
			WHEN 10 THEN  200
			
			WHEN 11 THEN  210
			
			WHEN 12 THEN  220
			
			WHEN 13 THEN  240
			
			WHEN 14 THEN  250
			
			WHEN 15 THEN  260
			
			WHEN 16 THEN  270
			
			WHEN 17 THEN  280
			
			WHEN 18 THEN  310
			
			WHEN 19 THEN  340
			
			WHEN 20 THEN  370
			
			WHEN 21 THEN  380
			
			WHEN 22 THEN  400
			
			WHEN 23 THEN  420
			
			WHEN 24 THEN  440
			
			WHEN 25 THEN  460
			
			WHEN 26 THEN  480
			
			WHEN 27 THEN  500
			
			WHEN 28 THEN  520
			
			WHEN 29 THEN  530
			
			WHEN 30 THEN  550
			
			WHEN 31 THEN  570
			
			WHEN 32 THEN  590
			
			WHEN 33 THEN  610
			
			WHEN 34 THEN  640
			
			WHEN 35 THEN  660
			
			WHEN 36 THEN  680
			
			WHEN 37 THEN  700
			
			WHEN 38 THEN  720
			
			WHEN 39 THEN  760
			
			WHEN 40 THEN  790
		    ELSE  .

       END AS &new_varname
FROM &table_name;
quit;
%mend;

%let var_name=NEW_SAT;
%let table_name=SATRnewtooldSATCR;
%let new_varname=OLD_SAT;

%new_sat_reading_to_old_sat_rd(&var_name,&table_name,&new_varname)



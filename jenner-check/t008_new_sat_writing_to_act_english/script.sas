data SATWtoACTW;
   infile datalines;
   input NEW_SAT ;
   datalines;
1250
460
35
31
.
27
NA
1500
42
5
;



%Macro new_sat_writing_to_act_english(var_name,table_name,new_varname);
	proc sql;
	SELECT &var_name,
       CASE &var_name

			WHEN . THEN  .
			
			WHEN 40 THEN  34
			
			WHEN 39 THEN  33
			
			WHEN 38 THEN  33
			
			WHEN 37 THEN  32
			
			WHEN 36 THEN  30
			
			WHEN 35 THEN  29
			
			WHEN 34 THEN  28
			
			WHEN 33 THEN  26
			
			WHEN 32 THEN  25
			
			WHEN 31 THEN  24
			
			WHEN 30 THEN  23
			
			WHEN 29 THEN  22
			
			WHEN 28 THEN  21
			
			WHEN 27 THEN  20
			
			WHEN 26 THEN  19
			
			WHEN 25 THEN  18
			
			WHEN 24 THEN  17
			
			WHEN 23 THEN  16
			
			WHEN 22 THEN  15
			
			WHEN 21 THEN  14
			
			WHEN 20 THEN  13
			
			WHEN 19 THEN  13
			
			WHEN 18 THEN  12
			
			WHEN 17 THEN  11
	  		ELSE .


       END AS &new_varname
FROM &table_name;
quit;
%mend;

%let var_name=NEW_SAT;
%let table_name=SATWtoACTW;
%let new_varname=ACTW;

%new_sat_writing_to_act_english(&var_name,&table_name,&new_varname)



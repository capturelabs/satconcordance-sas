data ACTEWtoSATWL;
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

%Macro act_english_to_new_sat_writing(var_name,table_name,new_varname);
	proc sql;
	SELECT &var_name,
       CASE &var_name
			WHEN . THEN .
	
			WHEN 36 THEN 40
	
			WHEN 35 THEN 40
	
			WHEN 34 THEN 39
	
			WHEN 33 THEN 38
	
			WHEN 32 THEN 37
	
			WHEN 31 THEN 36
	
			WHEN 30 THEN 36
	
			WHEN 29 THEN 35
	
			WHEN 28 THEN 34
	
			WHEN 27 THEN 33
	
			WHEN 26 THEN 33
	
			WHEN 25 THEN 32
	
			WHEN 24 THEN 31
	
			WHEN 23 THEN 30
	
			WHEN 22 THEN 29
	
			WHEN 21 THEN 28
	
			WHEN 20 THEN 27
	
			WHEN 19 THEN 26
	
			WHEN 18 THEN 25
	
			WHEN 17 THEN 24
	
			WHEN 16 THEN 23
	
			WHEN 15 THEN 22
	
			WHEN 14 THEN 21
	
			WHEN 13 THEN 19
	
			WHEN 12 THEN 19
	
			WHEN 11 THEN 18
	    	ELSE .

	   END AS &new_varname
FROM &table_name;
quit;
%mend;

%let var_name=ACT;
%let table_name=ACTEWtoSATWL;
%let new_varname=NEW_SAT;

%act_english_to_new_sat_writing(&var_name,&table_name,&new_varname)




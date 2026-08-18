data SATCRtonewSATR;
   infile datalines;
   input OLD_SAT ;
   datalines;
1250
460
310
370
280
220
27
NA
15
240
5
;



%Macro old_sat_read_to_new_sat_read(var_name,table_name,new_varname);
	proc sql;
	SELECT &var_name,
       CASE &var_name

			WHEN . THEN .
			
			WHEN 200 THEN 10
			
			WHEN 210 THEN 11
			
			WHEN 220 THEN 12
			
			WHEN 230 THEN 13
			
			WHEN 240 THEN 13
			
			WHEN 250 THEN 14
			
			WHEN 260 THEN 15
			
			WHEN 270 THEN 16
			
			WHEN 280 THEN 17
			
			WHEN 290 THEN 17
			
			WHEN 300 THEN 18
			
			WHEN 310 THEN 18
			
			WHEN 320 THEN 18
			
			WHEN 330 THEN 19
			
			WHEN 340 THEN 19
			
			WHEN 350 THEN 19
			
			WHEN 360 THEN 20
			
			WHEN 370 THEN 20
			
			WHEN 380 THEN 21
			
			WHEN 390 THEN 21
			
			WHEN 400 THEN 22
			
			WHEN 410 THEN 22
			
			WHEN 420 THEN 23
			
			WHEN 430 THEN 24
			
			WHEN 440 THEN 24
			
			WHEN 450 THEN 25
			
			WHEN 460 THEN 25
			
			WHEN 470 THEN 26
			
			WHEN 480 THEN 26
			
			WHEN 490 THEN 27
			
			WHEN 500 THEN 27
			
			WHEN 510 THEN 28
			
			WHEN 520 THEN 28
			
			WHEN 530 THEN 29
			
			WHEN 540 THEN 29
			
			WHEN 550 THEN 30
			
			WHEN 560 THEN 30
			
			WHEN 570 THEN 31
			
			WHEN 580 THEN 31
			
			WHEN 590 THEN 32
			
			WHEN 600 THEN 32
			
			WHEN 610 THEN 33
			
			WHEN 620 THEN 33
			
			WHEN 630 THEN 34
			
			WHEN 640 THEN 34
			
			WHEN 650 THEN 35
			
			WHEN 660 THEN 35
			
			WHEN 670 THEN 36
			
			WHEN 680 THEN 36
			
			WHEN 690 THEN 37
			
			WHEN 700 THEN 37
			
			WHEN 710 THEN 37
			
			WHEN 720 THEN 38
			
			WHEN 730 THEN 38
			
			WHEN 740 THEN 38
			
			WHEN 750 THEN 39
			
			WHEN 760 THEN 39
			
			WHEN 770 THEN 39
			
			WHEN 780 THEN 40
			
			WHEN 790 THEN 40
			
			WHEN 800 THEN 40
		    ELSE .





       END AS &new_varname
FROM &table_name;
quit;
%mend;

%let var_name=OLD_SAT;
%let table_name=SATCRtonewSATR;
%let new_varname=NEW_SAT;

%old_sat_read_to_new_sat_read(&var_name,&table_name,&new_varname)




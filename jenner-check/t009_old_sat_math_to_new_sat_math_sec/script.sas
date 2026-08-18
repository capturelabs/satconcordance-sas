data SAToldMtonewSATM;
   infile datalines;
   input OLD_SAT ;
   datalines;
1250
460
350
310

27
NA
15
240
5
;

%Macro old_sat_math_to_new_sat_math_sec(var_name,table_name,new_varname);
	proc sql;
	SELECT &var_name,
       CASE &var_name

			WHEN . THEN .
			
			WHEN 200 THEN 200
			
			WHEN 210 THEN 220
			
			WHEN 220 THEN 230
			
			WHEN 230 THEN 250
			
			WHEN 240 THEN 260
			
			WHEN 250 THEN 280
			
			WHEN 260 THEN 300
			
			WHEN 270 THEN 310
			
			WHEN 280 THEN 330
			
			WHEN 290 THEN 340
			
			WHEN 300 THEN 350
			
			WHEN 310 THEN 360
			
			WHEN 320 THEN 360
			
			WHEN 330 THEN 370
			
			WHEN 340 THEN 380
			
			WHEN 350 THEN 390
			
			WHEN 360 THEN 400
			
			WHEN 370 THEN 410
			
			WHEN 380 THEN 420
			
			WHEN 390 THEN 430
			
			WHEN 400 THEN 440
			
			WHEN 410 THEN 450
			
			WHEN 420 THEN 460
			
			WHEN 430 THEN 470
			
			WHEN 440 THEN 480
			
			WHEN 450 THEN 490
			
			WHEN 460 THEN 500
			
			WHEN 470 THEN 510
			
			WHEN 480 THEN 510
			
			WHEN 490 THEN 520
			
			WHEN 500 THEN 530
			
			WHEN 510 THEN 540
			
			WHEN 520 THEN 550
			
			WHEN 530 THEN 560
			
			WHEN 540 THEN 570
			
			WHEN 550 THEN 570
			
			WHEN 560 THEN 580
			
			WHEN 570 THEN 590
			
			WHEN 580 THEN 600
			
			WHEN 590 THEN 610
			
			WHEN 600 THEN 620
			
			WHEN 610 THEN 630
			
			WHEN 620 THEN 640
			
			WHEN 630 THEN 650
			
			WHEN 640 THEN 660
			
			WHEN 650 THEN 670
			
			WHEN 660 THEN 690
			
			WHEN 670 THEN 700
			
			WHEN 680 THEN 710
			
			WHEN 690 THEN 720
			
			WHEN 700 THEN 730
			
			WHEN 710 THEN 740
			
			WHEN 720 THEN 750
			
			WHEN 730 THEN 760
			
			WHEN 740 THEN 760
			
			WHEN 750 THEN 770
			
			WHEN 760 THEN 780
			
			WHEN 770 THEN 780
			
			WHEN 780 THEN 790
			
			WHEN 790 THEN 800
			
			WHEN 800 THEN 800
			ELSE .


       END AS &new_varname
FROM &table_name;
quit;
%mend;

%let var_name=OLD_SAT;
%let table_name=SAToldMtonewSATM;
%let new_varname=NEW_SAT;

%old_sat_math_to_new_sat_math_sec(&var_name,&table_name,&new_varname)






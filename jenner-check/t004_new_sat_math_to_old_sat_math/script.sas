data newSATMoldSATM;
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

%Macro new_sat_math_to_old_sat_math(var_name,table_name,new_varname);
	proc sql;
	SELECT &var_name,
       CASE &var_name

			WHEN . THEN  .
			
			WHEN 200 THEN  200
			
			WHEN 210 THEN  200
			
			WHEN 220 THEN  210
			
			WHEN 230 THEN  220
			
			WHEN 240 THEN  220
			
			WHEN 250 THEN  230
			
			WHEN 260 THEN  240
			
			WHEN 270 THEN  240
			
			WHEN 280 THEN  250
			
			WHEN 290 THEN  260
			
			WHEN 300 THEN  260
			
			WHEN 310 THEN  270
			
			WHEN 320 THEN  280
			
			WHEN 330 THEN  280
			
			WHEN 340 THEN  290
			
			WHEN 350 THEN  300
			
			WHEN 360 THEN  310
			
			WHEN 370 THEN  330
			
			WHEN 380 THEN  340
			
			WHEN 390 THEN  350
			
			WHEN 400 THEN  360
			
			WHEN 410 THEN  370
			
			WHEN 420 THEN  380
			
			WHEN 430 THEN  390
			
			WHEN 440 THEN  400
			
			WHEN 450 THEN  410
			
			WHEN 460 THEN  420
			
			WHEN 470 THEN  430
			
			WHEN 480 THEN  440
			
			WHEN 490 THEN  450
			
			WHEN 500 THEN  460
			
			WHEN 510 THEN  470
			
			WHEN 520 THEN  490
			
			WHEN 530 THEN  500
			
			WHEN 540 THEN  510
			
			WHEN 550 THEN  520
			
			WHEN 560 THEN  530
			
			WHEN 570 THEN  550
			
			WHEN 580 THEN  560
			
			WHEN 590 THEN  570
			
			WHEN 600 THEN  580
			
			WHEN 610 THEN  590
			
			WHEN 620 THEN  600
			
			WHEN 630 THEN  610
			
			WHEN 640 THEN  620
			
			WHEN 650 THEN  630
			
			WHEN 660 THEN  640
			
			WHEN 670 THEN  650
			
			WHEN 680 THEN  650
			
			WHEN 690 THEN  660
			
			WHEN 700 THEN  670
			
			WHEN 710 THEN  680
			
			WHEN 720 THEN  690
			
			WHEN 730 THEN  700
			
			WHEN 740 THEN  710
			
			WHEN 750 THEN  720
			
			WHEN 760 THEN  740
			
			WHEN 770 THEN  750
			
			WHEN 780 THEN  760
			
			WHEN 790 THEN  780
			
			WHEN 800 THEN  800
			ELSE .

       END AS &new_varname
FROM &table_name;
quit;
%mend;

%let var_name=NEW_SAT;
%let table_name=newSATMoldSATM;
%let new_varname=OLD_SAT;

%new_sat_math_to_old_sat_math(&var_name,&table_name,&new_varname)







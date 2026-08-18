data SATRnewtoACT;
   infile datalines missover;
   input NEW_SAT ;
   datalines;
12
460
350
312
1200
278
240
820
42
5
;



%Macro new_sat_to_act(var_name,table_name,new_varname);
	proc sql;
	SELECT &var_name,
       CASE &var_name
			WHEN . THEN  .
			
			WHEN 1600 THEN  36
			
			WHEN 1590 THEN  35
			
			WHEN 1580 THEN  35
			
			WHEN 1570 THEN  35
			
			WHEN 1560 THEN  35
			
			WHEN 1550 THEN  34
			
			WHEN 1540 THEN  34
			
			WHEN 1530 THEN  34
			
			WHEN 1520 THEN  34
			
			WHEN 1510 THEN  33
			
			WHEN 1500 THEN  33
			
			WHEN 1490 THEN  33
			
			WHEN 1480 THEN  32
			
			WHEN 1470 THEN  32
			
			WHEN 1460 THEN  32
			
			WHEN 1450 THEN  32
			
			WHEN 1440 THEN  31
			
			WHEN 1430 THEN  31
			
			WHEN 1420 THEN  31
			
			WHEN 1410 THEN  30
			
			WHEN 1400 THEN  30
			
			WHEN 1390 THEN  30
			
			WHEN 1380 THEN  29
			
			WHEN 1370 THEN  29
			
			WHEN 1360 THEN  29
			
			WHEN 1350 THEN  29
			
			WHEN 1340 THEN  28
			
			WHEN 1330 THEN  28
			
			WHEN 1320 THEN  28
			
			WHEN 1310 THEN  28
			
			WHEN 1300 THEN  27
			
			WHEN 1290 THEN  27
			
			WHEN 1280 THEN  27
			
			WHEN 1270 THEN  26
			
			WHEN 1260 THEN  26
			
			WHEN 1250 THEN  26
			
			WHEN 1240 THEN  26
			
			WHEN 1230 THEN  25
			
			WHEN 1220 THEN  25
			
			WHEN 1210 THEN  25
			
			WHEN 1200 THEN  25
			
			WHEN 1190 THEN  24
			
			WHEN 1180 THEN  24
			
			WHEN 1170 THEN  24
			
			WHEN 1160 THEN  24
			
			WHEN 1150 THEN  23
			
			WHEN 1140 THEN  23
			
			WHEN 1130 THEN  23
			
			WHEN 1120 THEN  22
			
			WHEN 1110 THEN  22
			
			WHEN 1100 THEN  22
			
			WHEN 1090 THEN  21
			
			WHEN 1080 THEN  21
			
			WHEN 1070 THEN  21
			
			WHEN 1060 THEN  21
			
			WHEN 1050 THEN  20
			
			WHEN 1040 THEN  20
			
			WHEN 1030 THEN  20
			
			WHEN 1020 THEN  20
			
			WHEN 1010 THEN  19
			
			WHEN 1000 THEN  19
			
			WHEN 990 THEN  19
			
			WHEN 980 THEN  19
			
			WHEN 970 THEN  18
			
			WHEN 960 THEN  18
			
			WHEN 950 THEN  18
			
			WHEN 940 THEN  18
			
			WHEN 930 THEN  17
			
			WHEN 920 THEN  17
			
			WHEN 910 THEN  17
			
			WHEN 900 THEN  17
			
			WHEN 890 THEN  16
			
			WHEN 880 THEN  16
			
			WHEN 870 THEN  16
			
			WHEN 860 THEN  16
			
			WHEN 850 THEN  15
			
			WHEN 840 THEN  15
			
			WHEN 830 THEN  15
			
			WHEN 820 THEN  15
			
			WHEN 810 THEN  15
			
			WHEN 800 THEN  14
			
			WHEN 790 THEN  14
			
			WHEN 780 THEN  14
			
			WHEN 770 THEN  14
			
			WHEN 760 THEN  14
			
			WHEN 750 THEN  13
			
			WHEN 740 THEN  13
			
			WHEN 730 THEN  13
			
			WHEN 720 THEN  13
			
			WHEN 710 THEN  12
			
			WHEN 700 THEN  12
			
			WHEN 690 THEN  12
			
			WHEN 680 THEN  12
			
			WHEN 670 THEN  12
			
			WHEN 660 THEN  12
			
			WHEN 650 THEN  12
			
			WHEN 640 THEN  12
			
			WHEN 630 THEN  12
			
			WHEN 620 THEN  11
			
			WHEN 610 THEN  11
			
			WHEN 600 THEN  11
			
			WHEN 590 THEN  11
			
			WHEN 580 THEN  11
			
			WHEN 570 THEN  11
			
			WHEN 560 THEN  11
	   		ELSE .



       END AS &new_varname
FROM &table_name;
quit;
%mend;

%let var_name=NEW_SAT;
%let table_name=SATRnewtoACT;
%let new_varname=OLD_SAT;

%new_sat_to_act(&var_name,&table_name,&new_varname)




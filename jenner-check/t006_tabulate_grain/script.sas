DATA grain_production;
   LENGTH Country $ 3 Type $ 5;
   INPUT Year country $ type $ Kilotons;
   CARDS;
1995 BRZ  Wheat    1516
1995 BRZ  Rice     11236
1995 BRZ  Corn     36276
1995 CHN  Wheat    102207
1995 CHN  Rice     185226
1995 CHN  Corn     112331
1995 IND  Wheat    63007
1995 IND  Rice     122372
1995 IND  Corn     9800
1995 INS  Wheat    .
1995 INS  Rice     49860
1995 INS  Corn     8223
1995 USA  Wheat    59494
1995 USA  Rice     7888
1995 USA  Corn     187300
1996 BRZ  Wheat    3302
1996 BRZ  Rice     10035
1996 BRZ  Corn     31975
1996 CHN  Wheat    109000
1996 CHN  Rice     190100
1996 CHN  Corn     119350
1996 IND  Wheat    62620
1996 IND  Rice     120012
1996 IND  Corn     8660
1996 INS  Wheat    .
1996 INS  Rice     51165
1996 INS  Corn     8925
1996 USA  Wheat    62099
1996 USA  Rice     7771
1996 USA  Corn     236064
;
RUN;

PROC TABULATE DATA = grain_production;
CLASS country type;
VAR Kilotons;
TABLE country type, MEAN*(Kilotons);
RUN;

PROC SORT DATA = grain_production OUT = grain_sorted;
BY year country type;
RUN;
 

PROC FORMAT;
VALUE $cntry 'BRZ'='Brazil'
             'CHN'='China'
             'IND'='India'
             'INS'='Indonesia'
             'USA'='United States';
RUN;

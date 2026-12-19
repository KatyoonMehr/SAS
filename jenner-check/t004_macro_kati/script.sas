
DATA Test;
INPUT Gender $ Age Income @@;
DATALINES;
F 26 23400 F 40 45000 F 25 26800 F 38 44900 
F 56 65000 M 23 38000 M 28 27250 M 60 68500 
M 22 95600 M 42 42050 M 39 85230 M 25 26450
F 18 23400 F 68 95000 F 20 26800 F 18 44900 
F 66 25000 M 17 28000 M 18 27250 M 67 68500 
M 22 25600 M 19 42050 M 19 25230 M 65 66450
;
RUN;


%MACRO Kati_1(MacroData=, Var1=, Var2=);
PROC SORT DATA=&MacroData;
By &Var1;
RUN;
PROC PRINT DATA=&MacroData NOOBS;
BY &Var1;
TITLE 'Categorised by &Var';
SUM &Var2;
RUN;
%MEND Kati_1;

%Kati_1 (MacroData=TEST, Var1=Gender, Var2=Income);
%MACRO Kati_2;
PROC SORT DATA=&MacroData;
By &Var1;
RUN;
PROC PRINT DATA=&MacroData NOOBS;
BY &Var1;
TITLE 'Categorised by &Var';
SUM &Var2;
RUN;
%MEND Kati_2;

%LET MacroData=Test;
%LET Var1=Gender;
%lET Var2=Income;
%Kati_2;

DATA Score;
INPUT ID S1 S2 S3;
CARDS;
1 85 95 75
2 75 85 65
3 65 45 31
4 80 85 75
5 90 96 75
6 91 86 77
7 76 65 77
8 80 75 80
9 65 65 70
10 70 80 90
;
RUN;

%LET data=Score;
%LET Var1=s1;
%LET Var2=s2;
%LET Var3=s3;

%MACRO M_Score (data=, Var1=, Var2=, Var3=);
PROC MEANS DATA=&data ;
VAR &Var1 &Var2 &Var3;
RUN;
PROC PRINT DATA=&data;
SUM &Var1 &Var2 &Var3;
RUN;
%MEND M_Score;

%M_Score (data=&data, Var1=&var1, Var2=&var2, Var3=&var3);

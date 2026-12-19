DATA HORSE_POWER;
LENGTH HORSE_POWER $12;
SET SASHELP.CARS;
    IF ENGINESIZE<=2 THEN HORSE_POWER="LOW";
  	ELSE IF 2<ENGINESIZE<=3 THEN HORSE_POWER="INTERMEDIATE";
    ELSE HORSE_POWER="HIGH";
RUN;
PROC PRINT DATA=HORSE_POWER;
VAR type make ENGINESIZE HORSE_POWER;
RUN;
/*Or*/
PROC SQL;
SELECT enginesize, make, type,
CASE
	WHEN  enginesize<=2   THEN "LOW"
	WHEN 2<enginesize<=3  THEN "INTERMEDIATE"
	ELSE                       "HIGH"
	END "HORSE_POWER"
FROM sashelp.cars;
QUIT;

PROC SQL;
SELECT COUNT(type) AS count
FROM sashelp.cars;
QUIT;

PROC SQL;
SELECT COUNT(DISTINCT type) AS count_type
FROM sashelp.cars;
QUIT;

PROC SQL;
SELECT DISTINCT type
FROM sashelp.cars;
QUIT;

PROC SQL;
SELECT type, SUM(invoice)AS total_amt_by_type format=dollar12.,
             MEAN(invoice)AS avg_amt_by_type format=dollar12.,
			 N(invoice)AS num_cars_by_type
FROM sashelp.cars
GROUP BY type;
QUIT;

PROC SQL;
SELECT * FROM sashelp.cars
GROUP BY type
ORDER BY type;
QUIT;

PROC SQL;
SELECT origin, type, sum(invoice) AS total_amt
FROM sashelp.cars
GROUP BY origin, type
ORDER BY origin DESC, type DESC;
QUIT;
*----------------------------------;

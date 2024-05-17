CREATE TABLE v0 ( v1 DECIMAL ) ; 
  INSERT INTO v0 VALUES ( 38 ) ; 
  INSERT INTO v0 ( v1 ) SELECT CASE v1 WHEN -128 THEN v1 ELSE -128 END FROM v0 AS v2 , v0 AS v4 , v0 , v0 AS v3 GROUP BY v1 , v1 ; 
  UPDATE v0 SET v1 = ( SELECT DISTINCT * FROM v0 GROUP BY 31784924.000000 ORDER BY v1 ASC , v1 ) ; 
/*
[force_exit_all] #0 0x0 -- no symbol name found
*/

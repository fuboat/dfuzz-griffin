CREATE TABLE v0 ( v1 DECIMAL ) ; 
  INSERT INTO v0 VALUES ( 94 ) ; 
  INSERT INTO v0 ( v1 ) SELECT CASE v1 WHEN 95 THEN v1 ELSE -128 END FROM v0 AS v2 , v0 , v0 AS v3 GROUP BY v1 , v1 ; 
  UPDATE v0 SET v1 = ( v1 , v1 - 0 ) / 8 ; 
/*
[force_exit_all] #0 0x7fd708035dc0 -- no symbol name found
*/

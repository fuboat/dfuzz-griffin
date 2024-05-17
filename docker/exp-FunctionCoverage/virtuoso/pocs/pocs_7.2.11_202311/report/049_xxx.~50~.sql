CREATE TABLE v0 ( v1 DOUBLE PRECISION ) ; 
  INSERT INTO v0 VALUES ( 4 ) ; 
  INSERT INTO v0 VALUES ( 52 ) ; 
  INSERT INTO v0 ( v1 ) SELECT ( SELECT v1 ) FROM ( SELECT 17 + 17399826.000000 AS v7 , 46312780.000000 AS v8 , 'x' AS v6 ) AS v3 , v0 AS v2 , v0 AS v5 , v0 , v0 AS v4 ; 
  SELECT v1 FROM v0 AS v11 , v0 AS v10 , v0 AS v9 NATURAL JOIN v0 WHERE v1 IN ( SELECT v1 FROM v0 AS v13 , v0 AS v12 , v0 AS v14 , v0 ) ORDER BY ( 67 , -128 ) DESC ; 
/*
[force_exit_all] #0 0x7acda2 (qi_inst_state_free+0x52)
[force_exit_all] #1 0x7ae062 (qi_free+0x372)
[force_exit_all] #2 0x7adc91 (qi_kill+0x2c1)
[force_exit_all] #3 0x7d1bf8 (sf_sql_free_stmt+0x448)
[force_exit_all] #4 0x7d1e66 (sf_sql_free_stmt_w+0x136)
[force_exit_all] #5 0x7d7a4c (sf_sql_free_stmt_wrapper+0x2c)
[force_exit_all] #6 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #7 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #8 0x7f8b31174609 (start_thread+0xd9)
[force_exit_all] #9 0x7f8b30f44133 (clone+0x43)
*/

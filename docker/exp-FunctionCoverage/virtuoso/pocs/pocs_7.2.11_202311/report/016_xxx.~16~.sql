CREATE TABLE v0 ( v1 INT UNIQUE ) ; 
 CREATE VIEW v6 AS SELECT * FROM v0 WHERE NOT EXISTS ( SELECT v1 FROM v0 AS v5 , v0 AS v4 , v0 AS v3 NATURAL JOIN v0 AS v2 NATURAL JOIN v0 WHERE v1 = v1 ) ORDER BY v1 + 25 , VARIANCE ( STDDEV_POP ( CUME_DIST ( 'x' ) ) , VAR_SAMP ( 'x' ) ) * CUME_DIST ( v1 ) ASC ; 
 UPDATE v0 SET v1 = ( SELECT CASE WHEN v1 < ( SELECT v1 FROM v0 WHERE v1 > 43 GROUP BY v1 ) THEN -1 END FROM v6 WHERE v1 = ( SELECT v1 FROM v6 WHERE v1 = v1 ORDER BY v1 , v1 DESC , v1 ASC ) ) WHERE 'x' ; 
/*
[force_exit_all] #0 0x71ddc1 (cv_subq_ret+0x41)
[force_exit_all] #1 0x72ce89 (sqlg_dfe_code+0x279)
[force_exit_all] #2 0x749a8a (sqlg_dt_query_1+0x156a)
[force_exit_all] #3 0x72ce44 (sqlg_dfe_code+0x234)
[force_exit_all] #4 0x749a8a (sqlg_dt_query_1+0x156a)
[force_exit_all] #5 0x74a9e7 (sqlg_top_1+0x107)
[force_exit_all] #6 0x7101c1 (sqlo_query_spec+0x1b1)
[force_exit_all] #7 0x7e0258 (sqlc_update_searched+0x548)
[force_exit_all] #8 0x6b9ac2 (sql_stmt_comp+0x812)
[force_exit_all] #9 0x6bc9d2 (sql_compile_1+0x1a62)
[force_exit_all] #10 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #11 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #12 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #13 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #14 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #15 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #16 0x7f19ade72609 (start_thread+0xd9)
[force_exit_all] #17 0x7f19adc42133 (clone+0x43)
*/

CREATE TABLE v0 ( v1 VARCHAR ( 500 ) ) ; 
 CREATE VIEW v2 AS SELECT TOP 5 ( CASE WHEN v0 . v1 = 10 THEN 'High' ELSE 'Mary' END ) AS x , v1 FROM v0 ORDER BY v1 DESC ; 
 DELETE FROM v2 WHERE NOT ( ( 1 ) IN ( SELECT REPEAT ( NULL , 10 ) FROM v0 AS AutoVacuum LEFT JOIN v0 ON v1 GROUP BY v1 ) ) ; 
/*
[force_exit_all] #0 0x7336ba (sqlg_parallel_ts_seq+0x18a)
[force_exit_all] #1 0x72d109 (sqlg_dfe_code+0x4f9)
[force_exit_all] #2 0x7321ec (sqlg_pred_1+0x17c)
[force_exit_all] #3 0x7324f9 (sqlg_pred_1+0x489)
[force_exit_all] #4 0x736c81 (sqlg_pred_body_1+0x231)
[force_exit_all] #5 0x7308f7 (sqlg_make_np_ts+0xc77)
[force_exit_all] #6 0x749750 (sqlg_dt_query_1+0x1230)
[force_exit_all] #7 0x74a9e7 (sqlg_top_1+0x107)
[force_exit_all] #8 0x7101c1 (sqlo_query_spec+0x1b1)
[force_exit_all] #9 0x7dd735 (sqlc_delete_searched+0x535)
[force_exit_all] #10 0x81afb8 (sqlc_delete_view+0x308)
[force_exit_all] #11 0x6b9b19 (sql_stmt_comp+0x869)
[force_exit_all] #12 0x6bc9d2 (sql_compile_1+0x1a62)
[force_exit_all] #13 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #14 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #15 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #16 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #17 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #18 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #19 0x7f417024d609 (start_thread+0xd9)
[force_exit_all] #20 0x7f417001d133 (clone+0x43)
*/

CREATE TABLE v0 ( v1 FLOAT ) ; 
 INSERT INTO v0 ( v1 , v1 ) VALUES ( 'racketeers' , NULL ) ; 
 INSERT INTO v0 SELECT 100 FROM v0 AS column_name LEFT JOIN v0 ON v1 CROSS JOIN v0 AS b_plus_one USING ( v1 , v1 ) ORDER BY 0 + 2 ; 
/*
[force_exit_all] #0 0x77aac4 (sqlo_expand_jts+0x1a4)
[force_exit_all] #1 0x77ab16 (sqlo_expand_jts+0x1f6)
[force_exit_all] #2 0x77ab34 (sqlo_expand_jts+0x214)
[force_exit_all] #3 0x77fa21 (sqlo_select_scope+0x1251)
[force_exit_all] #4 0x76fe17 (sqlo_scope+0x447)
[force_exit_all] #5 0x70e851 (sqlo_top_2+0x41)
[force_exit_all] #6 0x70e4a5 (sqlo_top_1+0x135)
[force_exit_all] #7 0x7101b1 (sqlo_query_spec+0x1a1)
[force_exit_all] #8 0x7dd0f1 (sqlc_insert+0x1441)
[force_exit_all] #9 0x6b9c37 (sql_stmt_comp+0x987)
[force_exit_all] #10 0x6bc9d2 (sql_compile_1+0x1a62)
[force_exit_all] #11 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #12 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #13 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #14 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #15 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #16 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #17 0x7f7e12985609 (start_thread+0xd9)
[force_exit_all] #18 0x7f7e12755133 (clone+0x43)
*/

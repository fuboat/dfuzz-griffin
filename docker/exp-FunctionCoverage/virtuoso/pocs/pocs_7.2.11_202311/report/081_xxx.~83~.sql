CREATE VIEW v0 ( v1 ) AS SELECT CASE WHEN 1 THEN 10 WHEN 9223372036854775807 THEN 'wait/lock/table/sql/handler' ELSE 'ignored_db' END ;
 SELECT 0 , 'x' AS remain FROM v0 ORDER BY * ;
/*
[force_exit_all] #0 0xf01c9f (stricmp+0x4f)
[force_exit_all] #1 0x780edd (sqlo_replace_as_exps+0x23d)
[force_exit_all] #2 0x780e5e (sqlo_replace_as_exps+0x1be)
[force_exit_all] #3 0x780e29 (sqlo_replace_as_exps+0x189)
[force_exit_all] #4 0x77f31f (sqlo_select_scope+0xb4f)
[force_exit_all] #5 0x76fe17 (sqlo_scope+0x447)
[force_exit_all] #6 0x70e851 (sqlo_top_2+0x41)
[force_exit_all] #7 0x70e4a5 (sqlo_top_1+0x135)
[force_exit_all] #8 0x70ffa6 (sqlo_top_select+0x156)
[force_exit_all] #9 0x6b9b6f (sql_stmt_comp+0x8bf)
[force_exit_all] #10 0x6bc9d2 (sql_compile_1+0x1a62)
[force_exit_all] #11 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #12 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #13 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #14 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #15 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #16 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #17 0x7f0ff06e6609 (start_thread+0xd9)
[force_exit_all] #18 0x7f0ff04b6133 (clone+0x43)
*/

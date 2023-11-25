CREATE TABLE v0 ( v3 CHAR(1) NULL , v2 CHAR(1) NULL , v1 INT NULL ) ;
 SELECT v3 ( 'arteriole' ) FROM v0 WHERE v1 = '313233' OR v3 = 'xyzz ' ORDER BY count ( * ) , v2 ;
/*
[force_exit_all] #0 0x7464e7 (sqlg_group_node+0x487)
[force_exit_all] #1 0x748e26 (sqlg_dt_query_1+0x906)
[force_exit_all] #2 0x74a9e7 (sqlg_top_1+0x107)
[force_exit_all] #3 0x70ffb4 (sqlo_top_select+0x164)
[force_exit_all] #4 0x6b9b6f (sql_stmt_comp+0x8bf)
[force_exit_all] #5 0x6bc9d2 (sql_compile_1+0x1a62)
[force_exit_all] #6 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #7 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #8 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #9 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #10 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #11 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #12 0x7f912251f609 (start_thread+0xd9)
[force_exit_all] #13 0x7f91222ef133 (clone+0x43)
*/

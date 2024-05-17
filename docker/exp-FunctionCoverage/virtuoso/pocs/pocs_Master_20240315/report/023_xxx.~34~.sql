SELECT RAND ( ) FROM SYS_KEY_COLUMNS GROUP BY ( - 4294967295 );
/*
[force_exit_all] #0 0x78c197 (sqlo_oby_exp_cols+0x147)
[force_exit_all] #1 0x7889e3 (sqlo_select_scope+0x10b3)
[force_exit_all] #2 0x777783 (sqlo_scope+0x4b3)
[force_exit_all] #3 0x714661 (sqlo_top_2+0x41)
[force_exit_all] #4 0x7142b5 (sqlo_top_1+0x135)
[force_exit_all] #5 0x716066 (sqlo_top_select+0x156)
[force_exit_all] #6 0x6bf21b (sql_stmt_comp+0x8bb)
[force_exit_all] #7 0x6c20b2 (sql_compile_1+0x1a62)
[force_exit_all] #8 0x7d5b40 (stmt_set_query+0x340)
[force_exit_all] #9 0x7d7a32 (sf_sql_execute+0x922)
[force_exit_all] #10 0x7d8dbe (sf_sql_execute_w+0x17e)
[force_exit_all] #11 0x7e1a7d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #12 0xe2a11c (future_wrapper+0x3fc)
[force_exit_all] #13 0xe31a1e (_thread_boot+0x11e)
[force_exit_all] #14 0x7f13673ee609 (start_thread+0xd9)
[force_exit_all] #15 0x7f13671be353 (clone+0x43)
*/

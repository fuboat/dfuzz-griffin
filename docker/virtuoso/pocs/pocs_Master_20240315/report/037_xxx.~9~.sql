SELECT CASE WHEN x THEN ( REGEXP_MATCH ( ) , ( 'Low' ) ) END x FROM ( SELECT 0 x ) x ORDER BY ( SELECT x FROM ( SELECT x ) x GROUP BY rollup ( x ) ORDER BY ( x ) );
/*
[force_exit_all] #0 0xe1b419 (gpf_notice+0x209)
[force_exit_all] #1 0x8308c6 (mp_data_col+0x546)
[force_exit_all] #2 0x830ef7 (qi_vec_init+0x2e7)
[force_exit_all] #3 0x7c99a2 (qr_exec+0x262)
[force_exit_all] #4 0x7d82b6 (sf_sql_execute+0x11a6)
[force_exit_all] #5 0x7d8dbe (sf_sql_execute_w+0x17e)
[force_exit_all] #6 0x7e1a7d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #7 0xe2a11c (future_wrapper+0x3fc)
[force_exit_all] #8 0xe31a1e (_thread_boot+0x11e)
[force_exit_all] #9 0x7f371535d609 (start_thread+0xd9)
[force_exit_all] #10 0x7f371512d353 (clone+0x43)
*/

CREATE TABLE v0 ( v1 INT ) ;
 SELECT '{a: 1, b: [2, 3] }' AS negative_value FROM v0 GROUP BY rollup ( v1 , v1 ) ;
/*
[force_exit_all] #0 0x7acece (qi_inst_state_free+0x17e)
[force_exit_all] #1 0x7ae062 (qi_free+0x372)
[force_exit_all] #2 0x7adc91 (qi_kill+0x2c1)
[force_exit_all] #3 0x7c0f96 (qr_exec+0x1926)
[force_exit_all] #4 0x7ce1d6 (sf_sql_execute+0x11a6)
[force_exit_all] #5 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #6 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #7 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #8 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #9 0x7fd73a5d2609 (start_thread+0xd9)
[force_exit_all] #10 0x7fd73a3a2133 (clone+0x43)
*/

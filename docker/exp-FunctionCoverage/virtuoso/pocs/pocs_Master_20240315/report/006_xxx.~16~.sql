SELECT ( x ) FROM ( SELECT 0 x ) x GROUP BY rollup ( 'nil' , x , x , x , x , x , x , x , x , x , x , x , x , x , x , x , x , x , x , x , x );
/*
[force_exit_all] #0 0xdf0cd7 (dk_free_tree+0x37)
[force_exit_all] #1 0x7b6fd3 (qi_inst_state_free+0x1b3)
[force_exit_all] #2 0x7b7f0c (qi_free+0x14c)
[force_exit_all] #3 0x7b7d61 (qi_kill+0x2c1)
[force_exit_all] #4 0x7cb066 (qr_exec+0x1926)
[force_exit_all] #5 0x7d82b6 (sf_sql_execute+0x11a6)
[force_exit_all] #6 0x7d8dbe (sf_sql_execute_w+0x17e)
[force_exit_all] #7 0x7e1a7d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #8 0xe2a11c (future_wrapper+0x3fc)
[force_exit_all] #9 0xe31a1e (_thread_boot+0x11e)
[force_exit_all] #10 0x7f25487c4609 (start_thread+0xd9)
[force_exit_all] #11 0x7f2548594353 (clone+0x43)
*/

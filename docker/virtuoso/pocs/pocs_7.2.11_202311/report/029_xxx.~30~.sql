CREATE TABLE v0 ( v1 INT , v2 CHAR(1) NOT NULL CHECK( '0/14B3C20' ) CHECK( ( v2 IN ( SELECT count ( '%\_history\_long' ) FROM v0 ORDER BY v2 ) ) ) PRIMARY KEY ) ;
 INSERT INTO v0 VALUES ( 10 , 0 ) 

/*
[force_exit_all] #0 0xe127b9 (gpf_notice+0x209)
[force_exit_all] #1 0x75f187 (subq_comp_func+0x117)
[force_exit_all] #2 0x75b604 (code_vec_run_1+0xa24)
[force_exit_all] #3 0x7af051 (qn_input+0x3c1)
[force_exit_all] #4 0x7c328a (qr_subq_exec+0x94a)
[force_exit_all] #5 0x7e296c (trig_call_1+0x29c)
[force_exit_all] #6 0x7e2dcb (trig_call+0x12b)
[force_exit_all] #7 0x7e38fa (trig_wrapper+0x1ba)
[force_exit_all] #8 0x7b6ab7 (insert_node_input+0xb7)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x7af05e (qn_input+0x3ce)
[force_exit_all] #11 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #12 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #13 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #14 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #15 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #16 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #17 0x7fa8c66ab609 (start_thread+0xd9)
[force_exit_all] #18 0x7fa8c647b133 (clone+0x43)
*/

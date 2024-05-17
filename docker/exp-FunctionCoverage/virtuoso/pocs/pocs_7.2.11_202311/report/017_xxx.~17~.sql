CREATE TABLE v0 ( v1 INT NULL ) ;
 UPDATE v0 SET v1 = ( SELECT 2 AS zero_value ) + ( SELECT 2 AS zero_value ) WHERE v1 IN ( SELECT v1 FROM v0 ) ;
/*
[force_exit_all] #0 0xc28580 (dc_add_int+0x70)
[force_exit_all] #1 0x7534bf (code_vec_run_v+0x20f)
[force_exit_all] #2 0x7af01f (qn_input+0x38f)
[force_exit_all] #3 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #4 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #5 0x7af05e (qn_input+0x3ce)
[force_exit_all] #6 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #7 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #8 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #9 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #10 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #11 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #12 0x7f7678682609 (start_thread+0xd9)
[force_exit_all] #13 0x7f7678452133 (clone+0x43)
*/

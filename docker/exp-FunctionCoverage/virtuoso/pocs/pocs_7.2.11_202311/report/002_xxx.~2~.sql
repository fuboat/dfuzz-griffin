CREATE TABLE v0 ( v1 nvarchar ) ; 
 INSERT INTO v0 VALUES ( 1 ) ; 
 INSERT INTO v0 SELECT MAX ( DISTINCT v1 ) FROM v0 ; 
 INSERT INTO v0 SELECT v1 FROM v0 WHERE ( SELECT ( SELECT v1 FROM v0 ) ) ; 
/*
[force_exit_all] #0 0x86df90 (box_col_len+0x90)
[force_exit_all] #1 0x88c0af (key_vec_insert+0x9df)
[force_exit_all] #2 0x7b679b (insert_node_run+0x8fb)
[force_exit_all] #3 0x7b6b1c (insert_node_input+0x11c)
[force_exit_all] #4 0x7af05e (qn_input+0x3ce)
[force_exit_all] #5 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #6 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #7 0x7af05e (qn_input+0x3ce)
[force_exit_all] #8 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #9 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #10 0x7af05e (qn_input+0x3ce)
[force_exit_all] #11 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #12 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #13 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #14 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #15 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #16 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #17 0x7ff3d19ba609 (start_thread+0xd9)
[force_exit_all] #18 0x7ff3d178a133 (clone+0x43)
*/

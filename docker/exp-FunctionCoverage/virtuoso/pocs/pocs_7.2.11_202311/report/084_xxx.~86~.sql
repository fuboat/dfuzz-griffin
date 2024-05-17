CREATE TABLE v0 ( v1 DATE NULL ) ;
 INSERT INTO v0 ( v1 , v1 ) VALUES ( 72057594037927935 , '-675 seconds' ) ;
/*
[force_exit_all] #0 0x4cbbad (time_t_to_dt+0x4d)
[force_exit_all] #1 0x658fbe (box_cast+0x7be)
[force_exit_all] #2 0x65e8f4 (box_cast_to+0x124)
[force_exit_all] #3 0x601bf0 (row_insert_cast+0x8e0)
[force_exit_all] #4 0x8283c4 (ssl_insert_cast+0xee4)
[force_exit_all] #5 0x7b6249 (insert_node_run+0x3a9)
[force_exit_all] #6 0x7b6b1c (insert_node_input+0x11c)
[force_exit_all] #7 0x7af05e (qn_input+0x3ce)
[force_exit_all] #8 0x7af05e (qn_input+0x3ce)
[force_exit_all] #9 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #10 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #11 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #12 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #13 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #14 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #15 0x7ffa0526d609 (start_thread+0xd9)
[force_exit_all] #16 0x7ffa0503d133 (clone+0x43)
*/

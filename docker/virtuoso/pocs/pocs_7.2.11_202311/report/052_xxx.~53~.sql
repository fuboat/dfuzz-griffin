CREATE TABLE v0 ( v1 FLOAT ) ; 
  INSERT INTO v0 VALUES ( 2147483647 ) ; 
  INSERT INTO v0 VALUES ( -128 ) ; 
  ( ( SELECT v1 FROM v0 WHERE v1 IN ( SELECT v1 , v1 FROM v0 WHERE v1 > 8 GROUP BY v1 , v1 , v1 ) ) ) ; 
/*
[force_exit_all] #0 0x9e7582 (qr_print+0x42)
[force_exit_all] #1 0x878de6 (sslr_qst_get+0xd6)
[force_exit_all] #2 0x81effc (select_node_input_vec+0x35c)
[force_exit_all] #3 0x7ba667 (select_node_input+0xa7)
[force_exit_all] #4 0x7af05e (qn_input+0x3ce)
[force_exit_all] #5 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #6 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #7 0x7af05e (qn_input+0x3ce)
[force_exit_all] #8 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #9 0x821c85 (subq_node_vec_input+0x4a5)
[force_exit_all] #10 0x7af05e (qn_input+0x3ce)
[force_exit_all] #11 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #12 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #13 0x7af05e (qn_input+0x3ce)
[force_exit_all] #14 0x7c084b (qr_exec+0x11db)
[force_exit_all] #15 0x7ce1d6 (sf_sql_execute+0x11a6)
[force_exit_all] #16 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #17 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #18 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #19 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #20 0x7fedfc381609 (start_thread+0xd9)
[force_exit_all] #21 0x7fedfc151133 (clone+0x43)
*/

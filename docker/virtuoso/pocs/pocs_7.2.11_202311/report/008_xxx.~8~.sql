CREATE TABLE v0 ( v1 DOUBLE PRECISION ) ; 
  INSERT INTO v0 VALUES ( -1 ) ; 
  INSERT INTO v0 ( v1 ) SELECT CASE v1 WHEN 42 THEN v1 ELSE 95 END FROM v0 AS v3 , v0 AS v4 , v0 , v0 AS v2 GROUP BY v1 , v1 ORDER BY CASE WHEN v1 >= 2147483647 THEN 'x' + ( SELECT ( CASE WHEN v1 NOT IN ( SELECT ( v1 / ( - v1 ) ) FROM v0 GROUP BY 'x' ) THEN v1 ELSE NULL END ) AS v5 ) WHEN 1 THEN 'x' ELSE ( 44 * v1 ) END ; 
/*
[force_exit_all] #0 0x5ea5d7 (box_deserialize_string+0x37)
[force_exit_all] #1 0x87917e (sslr_qst_get+0x46e)
[force_exit_all] #2 0x533fa9 (setp_order_row+0x499)
[force_exit_all] #3 0x63c182 (setp_node_run+0x4a2)
[force_exit_all] #4 0x63cc23 (setp_node_input+0x33)
[force_exit_all] #5 0x7af05e (qn_input+0x3ce)
[force_exit_all] #6 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #7 0x437069 (chash_read_input+0x1029)
[force_exit_all] #8 0x7af05e (qn_input+0x3ce)
[force_exit_all] #9 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #10 0x7af05e (qn_input+0x3ce)
[force_exit_all] #11 0x7bc82b (fun_ref_node_input+0x36b)
[force_exit_all] #12 0x7af05e (qn_input+0x3ce)
[force_exit_all] #13 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #14 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #15 0x7af05e (qn_input+0x3ce)
[force_exit_all] #16 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #17 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #18 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #19 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #20 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #21 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #22 0x7f798467a609 (start_thread+0xd9)
[force_exit_all] #23 0x7f798444a133 (clone+0x43)
*/

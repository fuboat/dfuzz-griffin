CREATE TABLE v0 ( v1 INT ) ; 
  INSERT INTO v0 VALUES ( 2147483647 ) ; 
  INSERT INTO v0 VALUES ( -1 ) ; 
  INSERT INTO v0 ( v1 , v1 , v1 ) SELECT 54 , v1 , -128 FROM v0 AS v4 , v0 , v0 AS v3 NATURAL JOIN v0 AS v2 ; 
  UPDATE v0 SET v1 = NULL WHERE ( v1 * 2147483647 , CASE WHEN v1 = 'x' THEN 75 WHEN DENSE_RANK ( 'x' ) THEN 25942677.000000 END + 16 * 127 ) IN ( SELECT v1 FROM v0 WHERE v1 >= 127 AND ( v1 * 16 , v1 , ( SELECT v1 FROM v0 WHERE ( v1 , v1 ) IN ( SELECT v1 , v1 AS v8 FROM v0 AS v6 NATURAL JOIN v0 AS v7 NATURAL JOIN v0 AS v5 NATURAL JOIN v0 WHERE v1 ) ORDER BY v1 ) ) - 'x' GROUP BY 48002391.000000 ) ; 
/*
[force_exit_all] #0 0xc201b3 (box_mpy+0x83)
[force_exit_all] #1 0x754c6e (code_vec_run_v+0x19be)
[force_exit_all] #2 0x7b86bb (end_node_input+0x13b)
[force_exit_all] #3 0x7af05e (qn_input+0x3ce)
[force_exit_all] #4 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #5 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #6 0x7af05e (qn_input+0x3ce)
[force_exit_all] #7 0x44c979 (chash_fill_input+0x589)
[force_exit_all] #8 0x5370af (hash_fill_node_input+0xef)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #11 0x44c52e (chash_fill_input+0x13e)
[force_exit_all] #12 0x5370af (hash_fill_node_input+0xef)
[force_exit_all] #13 0x7af05e (qn_input+0x3ce)
[force_exit_all] #14 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #15 0x44c52e (chash_fill_input+0x13e)
[force_exit_all] #16 0x5370af (hash_fill_node_input+0xef)
[force_exit_all] #17 0x7af05e (qn_input+0x3ce)
[force_exit_all] #18 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #19 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #20 0x7af05e (qn_input+0x3ce)
[force_exit_all] #21 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #22 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #23 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #24 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #25 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #26 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #27 0x7fa2b8a15609 (start_thread+0xd9)
[force_exit_all] #28 0x7fa2b87e5133 (clone+0x43)
*/

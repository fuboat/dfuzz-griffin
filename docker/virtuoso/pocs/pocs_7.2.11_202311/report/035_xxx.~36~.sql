CREATE TABLE v0 ( v1 DECIMAL UNIQUE ) ; 
 INSERT INTO v0 VALUES ( -1 ) ; 
 INSERT INTO v0 VALUES ( 37 ) ; 
 UPDATE v0 SET v1 = CASE WHEN v1 >= 0 THEN ( 80 * v1 ) WHEN ( SELECT v1 * 96 + v1 FROM v0 ) THEN 'x' WHEN 'x' THEN 'x' ELSE ( 8 * v1 ) END ; 
 SELECT v1 FROM v0 WHERE v1 IN ( SELECT v1 , 84 , ROW_NUMBER ( VARIANCE ( v1 ) ) FROM v0 ) ; 
/*
[force_exit_all] #0 0x82a0d9 (itc_param_cmp+0x149)
[force_exit_all] #1 0x4f0401 (gen_qsort+0x231)
[force_exit_all] #2 0x4f8d53 (gen_qmsort+0xa3)
[force_exit_all] #3 0x82d27c (itc_param_sort+0x9ac)
[force_exit_all] #4 0x7b2508 (ks_start_search+0xf18)
[force_exit_all] #5 0x7b53f8 (table_source_input_unique+0xa8)
[force_exit_all] #6 0x7af05e (qn_input+0x3ce)
[force_exit_all] #7 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #8 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x751d38 (subq_next+0x258)
[force_exit_all] #11 0x81fd2d (ins_vec_exists+0x7d)
[force_exit_all] #12 0x75537b (code_vec_run_v+0x20cb)
[force_exit_all] #13 0x7b86bb (end_node_input+0x13b)
[force_exit_all] #14 0x7af05e (qn_input+0x3ce)
[force_exit_all] #15 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #16 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #17 0x7af05e (qn_input+0x3ce)
[force_exit_all] #18 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #19 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #20 0x7af05e (qn_input+0x3ce)
[force_exit_all] #21 0x7c084b (qr_exec+0x11db)
[force_exit_all] #22 0x7ce1d6 (sf_sql_execute+0x11a6)
[force_exit_all] #23 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #24 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #25 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #26 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #27 0x7f5c2f09e609 (start_thread+0xd9)
[force_exit_all] #28 0x7f5c2ee6e133 (clone+0x43)
*/

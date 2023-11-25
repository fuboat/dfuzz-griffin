CREATE TABLE v0 ( v1 DECIMAL UNIQUE ) ; 
 INSERT INTO v0 VALUES ( ( SELECT ( ( SELECT v1 FROM v0 WHERE 82 = v1 ) ) FROM v0 ) ) ; 
 UPDATE v0 SET v1 = CASE WHEN v1 >= 4 THEN ( 28 * v1 ) WHEN ( SELECT v1 * 16 + v1 FROM v0 ) THEN 'x' WHEN 'x' THEN 'x' ELSE ( 0 * v1 ) END ; 
 CREATE TABLE v2 ( v3 INTEGER ) ; 
 INSERT INTO v0 SELECT v3 FROM v2 WHERE v3 IN ( SELECT SUM ( CASE WHEN v1 = 'x' THEN 0 END ) FROM v0 ) ; 
/*
[force_exit_all] #0 0x7556cb (code_vec_run_v+0x241b)
[force_exit_all] #1 0x7af60e (qn_ts_send_output+0xbe)
[force_exit_all] #2 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #3 0x7af05e (qn_input+0x3ce)
[force_exit_all] #4 0x7bc82b (fun_ref_node_input+0x36b)
[force_exit_all] #5 0x7af05e (qn_input+0x3ce)
[force_exit_all] #6 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #7 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #8 0x7af05e (qn_input+0x3ce)
[force_exit_all] #9 0x751d38 (subq_next+0x258)
[force_exit_all] #10 0x8201a2 (ins_vec_subq+0x2a2)
[force_exit_all] #11 0x753c6b (code_vec_run_v+0x9bb)
[force_exit_all] #12 0x7af01f (qn_input+0x38f)
[force_exit_all] #13 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #14 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #15 0x7af05e (qn_input+0x3ce)
[force_exit_all] #16 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #17 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #18 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #19 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #20 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #21 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #22 0x7f0758c05609 (start_thread+0xd9)
[force_exit_all] #23 0x7f07589d5133 (clone+0x43)
*/

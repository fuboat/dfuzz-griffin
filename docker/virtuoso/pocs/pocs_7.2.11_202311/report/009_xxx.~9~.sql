CREATE TABLE v0 ( v1 INT ) ;
 INSERT INTO v0 ( v1 , v1 , v1 ) VALUES ( 77 , -128 , -1 ) ;
 INSERT INTO v0 VALUES ( 4 ) ;
 SELECT CASE -128 / 56 WHEN v1 THEN 20 ELSE v1 + -2147483648 END , v1 FROM v0 UNION SELECT 19 , 0 * v1 FROM v0 GROUP BY v1 ;
/*
[force_exit_all] #0 0x42c769 (cha_cmp+0x69)
[force_exit_all] #1 0x4339cf (setp_chash_distinct_run+0x1dcf)
[force_exit_all] #2 0x434478 (setp_chash_distinct+0x3b8)
[force_exit_all] #3 0x63bdc3 (setp_node_run+0xe3)
[force_exit_all] #4 0x63cc23 (setp_node_input+0x33)
[force_exit_all] #5 0x7af05e (qn_input+0x3ce)
[force_exit_all] #6 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #7 0x437069 (chash_read_input+0x1029)
[force_exit_all] #8 0x7af05e (qn_input+0x3ce)
[force_exit_all] #9 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #10 0x7af05e (qn_input+0x3ce)
[force_exit_all] #11 0x63d1c3 (union_node_input+0x1d3)
[force_exit_all] #12 0x7518c7 (qr_resume_pending_nodes+0x197)
[force_exit_all] #13 0x751c9a (subq_next+0x1ba)
[force_exit_all] #14 0x821acb (subq_node_vec_input+0x2eb)
[force_exit_all] #15 0x7af05e (qn_input+0x3ce)
[force_exit_all] #16 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #17 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #18 0x7af05e (qn_input+0x3ce)
[force_exit_all] #19 0x7c084b (qr_exec+0x11db)
[force_exit_all] #20 0x7ce1d6 (sf_sql_execute+0x11a6)
[force_exit_all] #21 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #22 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #23 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #24 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #25 0x7f14fb425609 (start_thread+0xd9)
[force_exit_all] #26 0x7f14fb1f5133 (clone+0x43)
*/

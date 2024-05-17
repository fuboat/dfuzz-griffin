CREATE TABLE v0 ( v1 NUMERIC NOT NULL CHECK ( v2 / v2 - -32768 ) , v2 DOUBLE PRECISION ) ;
 INSERT INTO v0 VALUES ( 5789278.000000 , ( ( NULL , 50266043.000000 ) , ( 67802989.000000 , 8280349.000000 ) ) ) ;
 INSERT INTO v0 VALUES ( 65039825.000000 , CAST ( ( 46568115.000000 , CAST ( -1 AS FLOAT ) ) AS FLOAT ) ) ;
 INSERT INTO v0 VALUES ( 29033277.000000 , ( SELECT v2 FROM v0 WHERE v2 / 9 = -128 - ( 'x' , ( SELECT v2 FROM v0 WHERE v2 / -128 = - ( 67161163.000000 , 84717341.000000 ) OR ( v1 = ( SELECT v2 FROM v0 ) AND v2 < -1 ) ) ) OR 37 + v2 = v1 - 8 ORDER BY v1 ) ) ;
 INSERT INTO v0 VALUES ( 'x' , ( SELECT DISTINCT v1 * v2 FROM v0 WHERE 'x' ORDER BY ( SELECT v2 FROM v0 WHERE v1 NOT IN ( SELECT DISTINCT v2 , v1 , CASE WHEN v2 / -128 = 127 / ( v1 , v2 , v1 , v2 ) THEN v1 ELSE 90 END FROM v0 WHERE v1 <= v1 GROUP BY NULL ORDER BY - v1 ASC ) ORDER BY v1 DESC ) DESC , v1 ) ) ;
/*
[force_exit_all] #0 0x875810 (dc_append_box+0x50)
[force_exit_all] #1 0x4273ec (gb_values+0xcac)
[force_exit_all] #2 0x442765 (setp_chash_fill+0x415)
[force_exit_all] #3 0x63bd87 (setp_node_run+0xa7)
[force_exit_all] #4 0x63cc23 (setp_node_input+0x33)
[force_exit_all] #5 0x7af05e (qn_input+0x3ce)
[force_exit_all] #6 0x7af05e (qn_input+0x3ce)
[force_exit_all] #7 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #8 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x44c979 (chash_fill_input+0x589)
[force_exit_all] #11 0x5370af (hash_fill_node_input+0xef)
[force_exit_all] #12 0x7af05e (qn_input+0x3ce)
[force_exit_all] #13 0x7af05e (qn_input+0x3ce)
[force_exit_all] #14 0x7bc82b (fun_ref_node_input+0x36b)
[force_exit_all] #15 0x7af05e (qn_input+0x3ce)
[force_exit_all] #16 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #17 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #18 0x7af05e (qn_input+0x3ce)
[force_exit_all] #19 0x751d38 (subq_next+0x258)
[force_exit_all] #20 0x8201a2 (ins_vec_subq+0x2a2)
[force_exit_all] #21 0x753c6b (code_vec_run_v+0x9bb)
[force_exit_all] #22 0x7b8737 (end_node_input+0x1b7)
[force_exit_all] #23 0x7af05e (qn_input+0x3ce)
[force_exit_all] #24 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #25 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #26 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #27 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #28 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #29 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #30 0x7f32a977c609 (start_thread+0xd9)
[force_exit_all] #31 0x7f32a954c133 (clone+0x43)
*/

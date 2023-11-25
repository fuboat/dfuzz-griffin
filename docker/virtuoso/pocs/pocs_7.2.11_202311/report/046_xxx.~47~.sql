CREATE TABLE v0 ( v1 INTEGER CHECK ( v1 IS NOT NULL ) , v2 NUMERIC ) ; 
  INSERT INTO v0 VALUES ( 82 , ( ( 20454015.000000 , 13956074.000000 ) ) ) ; 
  INSERT INTO v0 VALUES ( 97 , -128 ) ; 
  INSERT INTO v0 ( v1 ) SELECT v2 FROM v0 WHERE 2147483647 NOT IN ( -32768 , 2147483647 ) OR 'x' OR v1 BETWEEN 'x' AND 'x' ; 
  INSERT INTO v0 SELECT * FROM v0 ORDER BY 'x' ; 
  UPDATE v0 SET v2 = 'x' WHERE ( CAST ( v1 AS VARCHAR ) , v2 ) OR ( SELECT v1 FROM v0 WHERE v2 IN ( SELECT DISTINCT * FROM v0 GROUP BY 'x' , 'x' ) OR v1 BETWEEN 'x' AND 'x' ) ; 
/*
[force_exit_all] #0 0xe127b9 (gpf_notice+0x209)
[force_exit_all] #1 0xdf9d06 (print_object2+0x916)
[force_exit_all] #2 0x5ff70e (box_to_any_1+0x50e)
[force_exit_all] #3 0x875c57 (dc_append_box+0x497)
[force_exit_all] #4 0x4273ec (gb_values+0xcac)
[force_exit_all] #5 0x44184a (setp_chash_fill_1i_d+0x1fa)
[force_exit_all] #6 0x442614 (setp_chash_fill+0x2c4)
[force_exit_all] #7 0x63bd87 (setp_node_run+0xa7)
[force_exit_all] #8 0x63cc23 (setp_node_input+0x33)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #11 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #12 0x7af05e (qn_input+0x3ce)
[force_exit_all] #13 0x44c979 (chash_fill_input+0x589)
[force_exit_all] #14 0x5370af (hash_fill_node_input+0xef)
[force_exit_all] #15 0x7af05e (qn_input+0x3ce)
[force_exit_all] #16 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #17 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #18 0x7af05e (qn_input+0x3ce)
[force_exit_all] #19 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #20 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #21 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #22 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #23 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #24 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #25 0x7f2f78545609 (start_thread+0xd9)
[force_exit_all] #26 0x7f2f78315133 (clone+0x43)
*/

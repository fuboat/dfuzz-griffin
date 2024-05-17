CREATE TABLE v0 ( v1 FLOAT , v2 DECIMAL NOT NULL ) ; 
  INSERT INTO v0 VALUES ( 63 , ( ( 16970615.000000 , 98991148.000000 ) ) ) ; 
  INSERT INTO v0 VALUES ( 53 , 0 ) ; 
  INSERT INTO v0 ( v2 ) SELECT v2 FROM v0 WHERE CASE WHEN ( CASE WHEN v2 IS NULL THEN -128 END ) IN ( SELECT * FROM v0 WHERE v2 BETWEEN 'x' AND 'x' OR v1 LIKE 'x' AND v2 IN ( 'x' , 'x' ) ) THEN 0 ELSE 41 * - v2 / 78 END ; 
  INSERT INTO v0 SELECT * FROM v0 ORDER BY 'x' ; 
  UPDATE v0 SET v2 = 'x' WHERE v2 LIKE 'x' AND v2 = 'x' AND v2 IN ( SELECT * FROM v0 WHERE ( v2 ) GROUP BY v2 , v2 ORDER BY v2 ) OR ( SELECT v1 + 8972273.000000 + 54 + 0 FROM v0 WHERE ( ( v2 , v2 ) , -1 ) IN ( SELECT DISTINCT * FROM v0 GROUP BY ( NULL , 95127693.000000 ) , 'x' , 'x' ) OR v1 BETWEEN 'x' AND 'x' ) ; 
/*
[force_exit_all] #0 0x895b56 (itc_pop_last_out+0x176)
[force_exit_all] #1 0x896813 (itc_vec_row_check+0xa13)
[force_exit_all] #2 0x617353 (itc_page_search+0xc13)
[force_exit_all] #3 0x61345f (itc_search+0x84f)
[force_exit_all] #4 0x896de4 (itc_vec_next+0x364)
[force_exit_all] #5 0x7b2565 (ks_start_search+0xf75)
[force_exit_all] #6 0x7b434e (table_source_input+0x99e)
[force_exit_all] #7 0x7af05e (qn_input+0x3ce)
[force_exit_all] #8 0x44c979 (chash_fill_input+0x589)
[force_exit_all] #9 0x5370af (hash_fill_node_input+0xef)
[force_exit_all] #10 0x7af05e (qn_input+0x3ce)
[force_exit_all] #11 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #12 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #13 0x7af05e (qn_input+0x3ce)
[force_exit_all] #14 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #15 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #16 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #17 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #18 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #19 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #20 0x7f152ae59609 (start_thread+0xd9)
[force_exit_all] #21 0x7f152ac29133 (clone+0x43)
*/

CREATE TABLE v0 ( v1 FLOAT UNIQUE , v2 INT ) ;
 INSERT INTO v0 VALUES ( NULL , 19 ) ;
 INSERT INTO v0 VALUES ( 66 , ( SELECT 27 , v1 FROM v0 WHERE v1 = 70 ) ) ;
 UPDATE v0 SET v2 = ( CASE WHEN v2 * v2 THEN 58 ELSE ( SELECT v1 FROM v0 WHERE v1 = -1 / CASE WHEN v1 = ( SELECT v1 FROM v0 WHERE ( CASE WHEN ( 66364951.000000 , 48909398.000000 ) AND v1 = v1 AND v1 THEN 1 ELSE v2 + 21297433.000000 * 96 + 38 END ) IN ( SELECT v1 FROM v0 WHERE v2 BETWEEN 'x' AND 'x' OR v1 BETWEEN 'x' AND 'x' * v2 GROUP BY 'x' ) ORDER BY v2 / 127 DESC ) THEN v2 + v1 * 2147483647 + 20958326.000000 END ) END ) ;
/*
[force_exit_all] #0 0xc1c3eb (cmp_boxes+0x7b)
[force_exit_all] #1 0x75e18b (code_vec_run_no_catch+0xf2b)
[force_exit_all] #2 0x8966e5 (itc_vec_row_check+0x8e5)
[force_exit_all] #3 0x617353 (itc_page_search+0xc13)
[force_exit_all] #4 0x61345f (itc_search+0x84f)
[force_exit_all] #5 0x896de4 (itc_vec_next+0x364)
[force_exit_all] #6 0x7b2565 (ks_start_search+0xf75)
[force_exit_all] #7 0x7b434e (table_source_input+0x99e)
[force_exit_all] #8 0x7af05e (qn_input+0x3ce)
[force_exit_all] #9 0x44c979 (chash_fill_input+0x589)
[force_exit_all] #10 0x5370af (hash_fill_node_input+0xef)
[force_exit_all] #11 0x7af05e (qn_input+0x3ce)
[force_exit_all] #12 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #13 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #14 0x7af05e (qn_input+0x3ce)
[force_exit_all] #15 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #16 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #17 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #18 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #19 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #20 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #21 0x7f31c99ef609 (start_thread+0xd9)
[force_exit_all] #22 0x7f31c97bf133 (clone+0x43)
*/

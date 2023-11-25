CREATE TABLE v0 ( v1 NUMERIC UNIQUE ) ;

 INSERT INTO v0 VALUES ( 127 ) ;

 UPDATE v0 SET v1 = CASE WHEN 16 THEN 2147483647 ELSE 89599554.000000 * ( SELECT v1 FROM v0 WHERE v1 > 19 + 95868930.000000 ) END + CASE WHEN ( 'x' , v1 + v1 ) > 27 + v1 THEN -128 ELSE v1 + 0 END ;

 SELECT DISTINCT NULL FROM v0 UNION SELECT * FROM v0 WHERE v1 < 0 + 88 AND -128 >= v1 AND NULL ;
/*
[force_exit_all] #0 0x6128f3 (itc_sample_row_check+0x283)
[force_exit_all] #1 0x61e32e (itc_matches_on_page+0x51e)
[force_exit_all] #2 0x61ed1f (itc_sample_1+0x3ef)
[force_exit_all] #3 0x6209da (itc_local_sample+0xb4a)
[force_exit_all] #4 0x6cdaa7 (sqlo_inx_sample_1+0x987)
[force_exit_all] #5 0x6d273f (sqlo_inx_sample+0x12f)
[force_exit_all] #6 0x6d0f7b (dfe_table_cost_ic_1+0x134b)
[force_exit_all] #7 0x6d3801 (dfe_table_cost_ic+0x71)
[force_exit_all] #8 0x6f40e2 (sqlo_choose_index+0x722)
[force_exit_all] #9 0x6f7434 (sqlo_tb_col_preds+0x1384)
[force_exit_all] #10 0x70193e (sqlo_place_table+0x104e)
[force_exit_all] #11 0x70967b (sqlo_try+0xdb)
[force_exit_all] #12 0x70ac5c (sqlo_layout_1+0x94c)
[force_exit_all] #13 0x6eadab (sqlo_layout+0x5fb)
[force_exit_all] #14 0x6edb6f (sqlo_place_dt_leaf+0xfdf)
[force_exit_all] #15 0x6ee00b (sqlo_place_dt_set+0x12b)
[force_exit_all] #16 0x6ef3bc (sqlo_place_dt+0xec)
[force_exit_all] #17 0x701485 (sqlo_place_table+0xb95)
[force_exit_all] #18 0x70967b (sqlo_try+0xdb)
[force_exit_all] #19 0x70ac5c (sqlo_layout_1+0x94c)
[force_exit_all] #20 0x6eadab (sqlo_layout+0x5fb)
[force_exit_all] #21 0x70eb45 (sqlo_top_2+0x335)
[force_exit_all] #22 0x70e4a5 (sqlo_top_1+0x135)
[force_exit_all] #23 0x70ffa6 (sqlo_top_select+0x156)
[force_exit_all] #24 0x6b9b6f (sql_stmt_comp+0x8bf)
[force_exit_all] #25 0x6b97c1 (sql_stmt_comp+0x511)
[force_exit_all] #26 0x6bc9d2 (sql_compile_1+0x1a62)
[force_exit_all] #27 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #28 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #29 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #30 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #31 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #32 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #33 0x7f69758fb609 (start_thread+0xd9)
[force_exit_all] #34 0x7f69756cb133 (clone+0x43)
*/

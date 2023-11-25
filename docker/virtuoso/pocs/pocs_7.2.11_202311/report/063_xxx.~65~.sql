CREATE TABLE v0 ( v1 INT ) ;

 UPDATE v0 SET v1 = 16 WHERE v1 = v1 + ( SELECT v1 FROM v0 WHERE v1 / ( CASE WHEN v1 NOT IN ( 59 ) AND ( ( 0 , 255 ) , ( 21 , 127 ) ) THEN ( SELECT * FROM v0 WHERE v1 NOT IN ( SELECT v1 FROM v0 WHERE v1 IN ( ( ( 82694108.000000 , 9307368.000000 ) , ( 77644510.000000 , 10822800.000000 ) ) , 0 , 'x' , 4 ) ORDER BY v1 [ 84 ] , v1 [ 84 ] ) ) ELSE v1 + 87 END ) ) ;
/*
[force_exit_all] #0 0xc999a2 (sqlg_place_dpipes+0x2e2)
[force_exit_all] #1 0x749cc8 (sqlg_dt_query_1+0x17a8)
[force_exit_all] #2 0x74a9e7 (sqlg_top_1+0x107)
[force_exit_all] #3 0x7101c1 (sqlo_query_spec+0x1b1)
[force_exit_all] #4 0x7e0258 (sqlc_update_searched+0x548)
[force_exit_all] #5 0x6b9ac2 (sql_stmt_comp+0x812)
[force_exit_all] #6 0x6bc9d2 (sql_compile_1+0x1a62)
[force_exit_all] #7 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #8 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #9 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #10 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #11 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #12 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #13 0x7fa3f0d5d609 (start_thread+0xd9)
[force_exit_all] #14 0x7fa3f0b2d133 (clone+0x43)
*/

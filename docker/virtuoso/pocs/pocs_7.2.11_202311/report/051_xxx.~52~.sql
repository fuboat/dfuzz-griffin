CREATE TABLE v0 ( v1 REAL ) ;
 INSERT INTO v0 SELECT 2 FROM v0 GROUP BY rollup ( v1 , v1 ) ;
/*
[force_exit_all] #0 0x8265f3 (qi_vec_init+0x2d3)
[force_exit_all] #1 0x7c152b (qr_dml_array_exec+0x17b)
[force_exit_all] #2 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #3 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #4 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #5 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #6 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #7 0x7faabca91609 (start_thread+0xd9)
[force_exit_all] #8 0x7faabc861133 (clone+0x43)
*/

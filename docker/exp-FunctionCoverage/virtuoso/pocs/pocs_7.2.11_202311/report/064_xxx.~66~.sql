CREATE TABLE v0 ( v1 CHAR(1) NULL , v3 REAL NULL , v2 INT CHECK( ( v2 - v2 ) ) ) ;
 UPDATE v0 SET v1 = count ( DISTINCT * ) + 1237962480 ;
/*
[force_exit_all] #0 0x80e31c (sqlg_vec_upd+0x5dc)
[force_exit_all] #1 0x8042f5 (qn_vec_slots+0x5d5)
[force_exit_all] #2 0x8022f2 (sqlg_vec_qns+0x4c2)
[force_exit_all] #3 0x81750c (sqlg_vector_subq+0xdc)
[force_exit_all] #4 0x817c51 (sqlg_vector+0x61)
[force_exit_all] #5 0x6bd2c5 (sql_compile_1+0x2355)
[force_exit_all] #6 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #7 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #8 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #9 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #10 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #11 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #12 0x7f132a3ee609 (start_thread+0xd9)
[force_exit_all] #13 0x7f132a1be133 (clone+0x43)
*/

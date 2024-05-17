CREATE TABLE v0 ( v1 VARCHAR(20) CHECK( ( SELECT 127 FROM v0 AS x GROUP BY v1 ) NOT LIKE 'x' ) ) ;
 DELETE FROM v0 WHERE NULL BETWEEN v1 AND ( SELECT v1 FROM v0 AS a JOIN v0 ON NULL = 'c' GROUP BY NULL ) ;
/*
[force_exit_all] #0 0x5ea5d7 (box_deserialize_string+0x37)
[force_exit_all] #1 0x88201d (vc_anynn_generic+0x14d)
[force_exit_all] #2 0x829253 (ks_vec_params+0xb73)
[force_exit_all] #3 0x7b1907 (ks_start_search+0x317)
[force_exit_all] #4 0x7b434e (table_source_input+0x99e)
[force_exit_all] #5 0x7af05e (qn_input+0x3ce)
[force_exit_all] #6 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #7 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #8 0x7af05e (qn_input+0x3ce)
[force_exit_all] #9 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #10 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #11 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #12 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #13 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #14 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #15 0x7f24de653609 (start_thread+0xd9)
[force_exit_all] #16 0x7f24de423133 (clone+0x43)
*/

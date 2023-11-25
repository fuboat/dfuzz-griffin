CREATE TABLE v0 ( v1 INT , v2 BIGINT PRIMARY KEY) ;
 INSERT INTO v0 VALUES ( 20 , -1 ) ;
 SELECT v1 + 77 , v2 FROM v0 UNION SELECT v2 , CASE WHEN 92 THEN 86 ELSE ( ( 32433852.000000 , 70038895.000000 ) , ( 64572024.000000 , 4442219.000000 ) ) END FROM v0 ORDER BY v2 + -1 * 40 ;
/*
[force_exit_all] #0 0x876418 (box_deserialize_reusing+0x38)
[force_exit_all] #1 0x87917e (sslr_qst_get+0x46e)
[force_exit_all] #2 0x81f2f6 (select_node_input_vec+0x656)
[force_exit_all] #3 0x7ba667 (select_node_input+0xa7)
[force_exit_all] #4 0x7af05e (qn_input+0x3ce)
[force_exit_all] #5 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #6 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #7 0x7af05e (qn_input+0x3ce)
[force_exit_all] #8 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #11 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #12 0x7af05e (qn_input+0x3ce)
[force_exit_all] #13 0x7c084b (qr_exec+0x11db)
[force_exit_all] #14 0x7ce1d6 (sf_sql_execute+0x11a6)
[force_exit_all] #15 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #16 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #17 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #18 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #19 0x7fca3837c609 (start_thread+0xd9)
[force_exit_all] #20 0x7fca3814c133 (clone+0x43)
*/

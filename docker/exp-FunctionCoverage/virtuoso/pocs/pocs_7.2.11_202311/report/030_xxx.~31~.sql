CREATE TABLE v0 ( v1 DECIMAL NOT NULL PRIMARY KEY ) ; 
  INSERT INTO v0 VALUES ( -1 ) ; 
  INSERT INTO v0 VALUES ( ( SELECT ALL CASE WHEN 97 THEN -2147483648 / 45 WHEN 51 THEN 0 ELSE ( ( 77534451.000000 , 12703010.000000 ) , ( 73193338.000000 , 69780732.000000 ) ) / -1 END ) ) ; 
  INSERT INTO v0 SELECT DISTINCT CASE WHEN - v1 / 63 THEN v1 ELSE 255 END * -1 FROM v0 ORDER BY v1 ; 
/*
[force_exit_all] #0 0x7fcd1919200b (gsignal+0xcb)
[force_exit_all] #1 0x7fcd19171859 (abort+0x12b)
[force_exit_all] #2 0x7fcd191dc26e (__fsetlocking+0x42e)
[force_exit_all] #3 0x7fcd191e42fc (pthread_attr_setschedparam+0x54c)
[force_exit_all] #4 0x7fcd191e6042 (pthread_attr_setschedparam+0x2292)
[force_exit_all] #5 0xded961 (hash_table_destroy+0x181)
[force_exit_all] #6 0xe09c2b (mp_free_all_large+0x16b)
[force_exit_all] #7 0xe09aa0 (mp_free+0x280)
[force_exit_all] #8 0x7ae0ba (qi_free+0x3ca)
[force_exit_all] #9 0x7adc91 (qi_kill+0x2c1)
[force_exit_all] #10 0x7bea71 (qi_handle_reset+0x5f1)
[force_exit_all] #11 0x7c2707 (qr_dml_array_exec+0x1357)
[force_exit_all] #12 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #13 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #14 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #15 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #16 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #17 0x7fcd1949e609 (start_thread+0xd9)
[force_exit_all] #18 0x7fcd1926e133 (clone+0x43)
*/

CREATE TABLE v0 ( v1 DECIMAL NOT NULL PRIMARY KEY ) ; 
  INSERT INTO v0 VALUES ( ( SELECT ALL CASE WHEN -1 THEN -128 / -1 WHEN 64 THEN 8 ELSE ( ( 8097694.000000 , 80665438.000000 ) , ( 48585199.000000 , 37795528.000000 ) ) / 16 END ) ) ; 
  INSERT INTO v0 SELECT CASE WHEN - v1 / 8 THEN v1 ELSE 26 END * -1 FROM v0 ORDER BY v1 ; 
/*
[force_exit_all] #0 0xe127b9 (gpf_notice+0x209)
[force_exit_all] #1 0xe10a92 (mm_free_sized+0x232)
[force_exit_all] #2 0xde8381 (dk_free_tree+0x341)
[force_exit_all] #3 0x7ac4a6 (ssl_free_data_v+0x266)
[force_exit_all] #4 0x7acf03 (qi_inst_state_free+0x1b3)
[force_exit_all] #5 0x7ae062 (qi_free+0x372)
[force_exit_all] #6 0x7adc91 (qi_kill+0x2c1)
[force_exit_all] #7 0x7bea71 (qi_handle_reset+0x5f1)
[force_exit_all] #8 0x7c2707 (qr_dml_array_exec+0x1357)
[force_exit_all] #9 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #10 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #11 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #12 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #13 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #14 0x7ff4f23fe609 (start_thread+0xd9)
[force_exit_all] #15 0x7ff4f21ce133 (clone+0x43)
*/

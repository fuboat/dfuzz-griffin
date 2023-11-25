CREATE TABLE v0 ( v1 DECIMAL NOT NULL PRIMARY KEY ) ; 
  INSERT INTO v0 VALUES ( -1 ) ; 
  INSERT INTO v0 VALUES ( ( SELECT ALL CASE WHEN 8 THEN -2147483648 / 21 WHEN 79 THEN 0 ELSE ( ( 12694960.000000 , 75962290.000000 ) , ( 47023987.000000 , 40438613.000000 ) ) / -1 END ) ) ; 
  INSERT INTO v0 SELECT DISTINCT CASE WHEN - v1 / 44 THEN v1 ELSE -1 END * 51 FROM v0 ORDER BY v1 , v1 , v1 * v1 ASC ; 
/*
[force_exit_all] #0 0x7fbc3998300b (gsignal+0xcb)
[force_exit_all] #1 0x7fbc39962859 (abort+0x12b)
[force_exit_all] #2 0x7fbc399cd26e (__fsetlocking+0x42e)
[force_exit_all] #3 0x7fbc399d52fc (pthread_attr_setschedparam+0x54c)
[force_exit_all] #4 0x7fbc399d5acc (pthread_attr_setschedparam+0xd1c)
[force_exit_all] #5 0x7fbc399d7c83 (pthread_attr_setschedparam+0x2ed3)
[force_exit_all] #6 0x7fbc399da299 (__libc_malloc+0x1b9)
[force_exit_all] #7 0xe20a3b (dk_alloc_reserve_malloc+0x2b)
[force_exit_all] #8 0xde4180 (dk_alloc+0x30)
[force_exit_all] #9 0xded492 (hash_table_init+0x142)
[force_exit_all] #10 0xe0977c (mem_pool_alloc+0x5c)
[force_exit_all] #11 0x6bb49a (sql_compile_1+0x52a)
[force_exit_all] #12 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #13 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #14 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #15 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #16 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #17 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #18 0x7fbc39c8f609 (start_thread+0xd9)
[force_exit_all] #19 0x7fbc39a5f133 (clone+0x43)
*/

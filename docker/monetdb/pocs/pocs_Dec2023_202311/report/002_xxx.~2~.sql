CREATE TABLE v0 ( v1 oid );
 INSERT INTO v0 ( v1 ) VALUES ( 5 ) , ( 1 ) , ( 356 ) , ( 23 ) , ( 222 ) , ( 136 ) , ( 579 ) , ( 1 ) , ( 5 ) , ( 10 ) , ( 3 ) , ( 10 ) , ( 2 );
 UPDATE v0 SET v1 = ( SELECT greatest ( ( ( v1 ) ) , sql_min ( ( NULL ) , v1 ) ) ) ;  
/*
[force_exit_all] #0 0x7ff7b07fa9aa (BATcalcmax_no_nil+0x5bea)
[force_exit_all] #1 0x7ff7b03a1224 (CMDbatMAX_no_nil+0x334)
[force_exit_all] #2 0x7ff7b021929f (runMALsequence+0xf0f)
[force_exit_all] #3 0x7ff7b021e933 (DFLOWworker+0x4a3)
[force_exit_all] #4 0x7ff7b10a08a7 (thread_starter+0xc7)
[force_exit_all] #5 0x7ff7afbbb609 (start_thread+0xd9)
[force_exit_all] #6 0x7ff7afade133 (clone+0x43)
*/

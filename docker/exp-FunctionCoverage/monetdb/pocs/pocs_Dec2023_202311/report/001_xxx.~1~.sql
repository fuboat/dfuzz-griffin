CREATE TABLE v0 ( v1 oid ) ; 
 INSERT INTO v0 ( v1 ) VALUES ( NULL ) , ( 3 ) , ( 46 ) , ( 10 ) , ( 1 ) ; 
 DELETE FROM v0 WHERE v1 <= ( SELECT 2 AS zero WHERE ( v1 BETWEEN 1 AND ( SELECT MAX ( v1 ) FROM v0 name ) ) >= v1 ) ;  
/*
[force_exit_all] #0 0x7f7f51281dbc (BATcalcbetween_intern+0x14b1c)
[force_exit_all] #1 0x7f7f5128ea68 (BATcalcbetweencstbat+0x668)
[force_exit_all] #2 0x7f7f50d97df8 (CMDbatBETWEEN+0x788)
[force_exit_all] #3 0x7f7f50c0f29f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7f7f50c14933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7f7f51a968a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7f7f505b1609 (start_thread+0xd9)
[force_exit_all] #7 0x7f7f504d4133 (clone+0x43)
*/

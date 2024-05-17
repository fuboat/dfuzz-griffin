CREATE TABLE v0 ( v1 CHAR ( 100 ) );
 INSERT INTO v0 VALUES ( 222 ) , ( 10 ) , ( 3 ) , ( 947 ) , ( 742 ) , ( 1 ) , ( 306 ) , ( 10 ) , ( 510 ) , ( 1.100000 ) , ( 9223372036854775807 ) , ( 333 ) , ( 106 ) , ( 10 ) , ( 10 ) , ( 10 ) , ( 10 ) , ( 10 ) , ( NULL ) , ( 222 ) , ( 10.100000 ) , ( 5 ) , ( 2 ) , ( 1 ) , ( 2 ) , ( 34 ) ; 
 INSERT INTO v0 ( v1 ) SELECT group_concat ( 'table tn3 row 99' ) FROM v0 , v0 AS tri , v0 AS OMW WHERE 10 LIMIT 4 ; 
 SELECT levenshtein ( v1 , v1 , 16 , 10 , 561 ) , v1 , v1 FROM v0 ;  
/*
[force_exit_all] #0 0x7f73c9358e84 (dameraulevenshtein+0x474)
[force_exit_all] #1 0x7f73c934f4e0 (TXTSIMlevenshtein+0xe0)
[force_exit_all] #2 0x7f73c91e929f (runMALsequence+0xf0f)
[force_exit_all] #3 0x7f73c91e7f3e (runMAL+0xee)
[force_exit_all] #4 0x7f73c8c95bf2 (SQLrun+0x142)
[force_exit_all] #5 0x7f73c8c976b9 (SQLengineIntern+0xc9)
[force_exit_all] #6 0x7f73c8c94399 (SQLengine_+0x1139)
[force_exit_all] #7 0x7f73c8c914fe (SQLengine+0x3e)
[force_exit_all] #8 0x7f73c920f2cf (runScenario+0x6f)
[force_exit_all] #9 0x7f73c92104de (MSscheduleClient+0xb6e)
[force_exit_all] #10 0x7f73c9347182 (doChallenge+0x132)
[force_exit_all] #11 0x7f73ca0708a7 (thread_starter+0xc7)
[force_exit_all] #12 0x7f73c8b8b609 (start_thread+0xd9)
[force_exit_all] #13 0x7f73c8aae133 (clone+0x43)
*/

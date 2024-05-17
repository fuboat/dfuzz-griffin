CREATE TABLE v0 ( v1 , v2 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 SELECT * FROM v0 WHERE v2 = ( SELECT AVG ( v2 ) OVER ( ROWS 0 PRECEDING ) );
/*
[force_exit_all] #0 0x7f5406603e8b (GDKanalyticalavginteger+0xda0b)
[force_exit_all] #1 0x7f5405100eed (SQLavginteger+0x27d)
[force_exit_all] #2 0x7f540556529f (runMALsequence+0xf0f)
[force_exit_all] #3 0x7f540556a933 (DFLOWworker+0x4a3)
[force_exit_all] #4 0x7f54063ec8a7 (thread_starter+0xc7)
[force_exit_all] #5 0x7f5404f07609 (start_thread+0xd9)
[force_exit_all] #6 0x7f5404e2a133 (clone+0x43)
*/

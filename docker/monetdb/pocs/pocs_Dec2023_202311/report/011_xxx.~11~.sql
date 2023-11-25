CREATE TABLE v0 ( v1 , v2 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 SELECT * FROM v0 WHERE v2 = ( SELECT AVG ( v2 ) OVER ( ROWS 0 PRECEDING ) );
/*
[force_exit_all] #0 0x7f2886dfeef0 (GDKanalyticalavginteger+0xda70)
[force_exit_all] #1 0x7f28858fbeed (SQLavginteger+0x27d)
[force_exit_all] #2 0x7f2885d6029f (runMALsequence+0xf0f)
[force_exit_all] #3 0x7f2885d65933 (DFLOWworker+0x4a3)
[force_exit_all] #4 0x7f2886be78a7 (thread_starter+0xc7)
[force_exit_all] #5 0x7f2885702609 (start_thread+0xd9)
[force_exit_all] #6 0x7f2885625133 (clone+0x43)
*/

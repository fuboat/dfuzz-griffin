CREATE TABLE v0 ( v1 , v2 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 UPDATE v0 SET v2 = 1622470128 WHERE ( v2 ) IS NULL OR ( SELECT MIN ( v2 ) OVER ( ROWS UNBOUNDED PRECEDING ) WHERE v2 = v2 ) < 319 ;  
/*
[force_exit_all] #0 0x7fb40e216249 (strCmp+0xd9)
[force_exit_all] #1 0x7fb40e5afa8c (GDKanalyticalmin+0xd08c)
[force_exit_all] #2 0x7fb40d004ab5 (SQLmin+0x245)
[force_exit_all] #3 0x7fb40d46c29f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7fb40d471933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7fb40e2f38a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7fb40ce0e609 (start_thread+0xd9)
[force_exit_all] #7 0x7fb40cd31133 (clone+0x43)
*/

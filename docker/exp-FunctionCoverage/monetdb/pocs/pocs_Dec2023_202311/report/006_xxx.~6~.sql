CREATE TABLE v0 ( v1 , v2 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 SELECT * FROM v0 WHERE v1 = ( SELECT STDDEV_POP ( v1 ) OVER ( ROWS 1 PRECEDING ) ) ;  
/*
[force_exit_all] #0 0x7f5e372e5b54 (GDKanalytical_stddev_pop+0xc8b4)
[force_exit_all] #1 0x7f5e35dc33c3 (do_stddev_and_variance+0x293)
[force_exit_all] #2 0x7f5e35dc35da (SQLstddev_pop+0x4a)
[force_exit_all] #3 0x7f5e3622729f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7f5e3622c933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7f5e370ae8a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7f5e35bc9609 (start_thread+0xd9)
[force_exit_all] #7 0x7f5e35aec133 (clone+0x43)
*/

CREATE TABLE v0 ( v1 , v2 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 UPDATE v0 SET v2 = ( SELECT newurl ( '2022-12-12 00:00:00' , VAR_POP ( CAST ( NULL AS REAL ) ) OVER ( ROWS 166 PRECEDING ) , v1 ) ) ;  
/*
[force_exit_all] #0 0x7ffac91047f4 (GDKanalytical_variance_pop+0xeb44)
[force_exit_all] #1 0x7ffac7bbe3c3 (do_stddev_and_variance+0x293)
[force_exit_all] #2 0x7ffac7bbe69a (SQLvar_pop+0x4a)
[force_exit_all] #3 0x7ffac802229f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7ffac8027933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7ffac8ea98a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7ffac79c4609 (start_thread+0xd9)
[force_exit_all] #7 0x7ffac78e7133 (clone+0x43)
*/

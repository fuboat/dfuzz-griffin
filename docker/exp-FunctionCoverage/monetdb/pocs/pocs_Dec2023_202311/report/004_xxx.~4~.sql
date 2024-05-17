CREATE TABLE v0 ( v2 , v1 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 DELETE FROM v0 WHERE v2 = ( SELECT covar_pop ( v2 , v2 ) OVER ( ROWS 0 PRECEDING ) ) ;  
/*
[force_exit_all] #0 0x7f83e6102b4f (GDKanalytical_covariance_pop+0xd17f)
[force_exit_all] #1 0x7f83e4b9c497 (do_covariance_and_correlation+0xd67)
[force_exit_all] #2 0x7f83e4bae563 (SQLcovar_pop+0x53)
[force_exit_all] #3 0x7f83e4fff29f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7f83e5004933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7f83e5e868a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7f83e49a1609 (start_thread+0xd9)
[force_exit_all] #7 0x7f83e48c4133 (clone+0x43)
*/

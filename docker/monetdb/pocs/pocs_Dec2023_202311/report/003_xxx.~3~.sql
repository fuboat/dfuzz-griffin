CREATE TABLE v0 ( v1 , v2 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 DELETE FROM v0 WHERE NULLIF ( v2 , v2 = ( SELECT corr ( v1 , v1 ) OVER ( ROWS 2 PRECEDING ) ) ) ;  
/*
[force_exit_all] #0 0x7f413b189c02 (GDKanalytical_correlation+0xdbb2)
[force_exit_all] #1 0x7f4139c11497 (do_covariance_and_correlation+0xd67)
[force_exit_all] #2 0x7f4139c235db (SQLcorr+0x5b)
[force_exit_all] #3 0x7f413a07429f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7f413a079933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7f413aefb8a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7f4139a16609 (start_thread+0xd9)
[force_exit_all] #7 0x7f4139939133 (clone+0x43)
*/

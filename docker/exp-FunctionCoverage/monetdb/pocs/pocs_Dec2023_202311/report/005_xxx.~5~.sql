CREATE TABLE v0 ( v1 , v2 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 UPDATE v0 SET v1 = 1 WHERE v2 = ( SELECT covar_samp ( v1 , v1 ) OVER ( ROWS UNBOUNDED PRECEDING ) ) ;  
/*
[force_exit_all] #0 0x7f6f365554ef (GDKanalytical_covariance_samp+0xe0cf)
[force_exit_all] #1 0x7f6f35000497 (do_covariance_and_correlation+0xd67)
[force_exit_all] #2 0x7f6f34fff70e (SQLcovar_samp+0x5e)
[force_exit_all] #3 0x7f6f3546329f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7f6f35468933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7f6f362ea8a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7f6f34e05609 (start_thread+0xd9)
[force_exit_all] #7 0x7f6f34d28133 (clone+0x43)
*/

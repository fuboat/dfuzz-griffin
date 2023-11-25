CREATE TABLE v0 ( v1 , v2 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 ; 
 DELETE FROM v0 WHERE ( v2 ) IS NULL OR ( SELECT VAR_SAMP ( v1 ) OVER ( ROWS 0 PRECEDING ) FROM v0 GROUP BY 10 ) < 10;
/*
[force_exit_all] #0 0x7f38f8157e94 (GDKanalytical_variance_samp+0xd1e4)
[force_exit_all] #1 0x7f38f6c243c3 (do_stddev_and_variance+0x293)
[force_exit_all] #2 0x7f38f6c2463a (SQLvar_samp+0x4a)
[force_exit_all] #3 0x7f38f708829f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7f38f708d933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7f38f7f0f8a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7f38f6a2a609 (start_thread+0xd9)
[force_exit_all] #7 0x7f38f694d133 (clone+0x43)
*/

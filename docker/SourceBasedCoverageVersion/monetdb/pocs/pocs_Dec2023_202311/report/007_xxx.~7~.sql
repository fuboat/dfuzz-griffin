CREATE TABLE v0 ( v2 , v1 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 SELECT isaurl ( ( ( SELECT STDDEV_SAMP ( v2 ) OVER ( ROWS UNBOUNDED PRECEDING ) ) ) ) FROM v0;
/*
[force_exit_all] #0 0x7f3be17ff104 (GDKanalytical_stddev_samp+0xd594)
[force_exit_all] #1 0x7f3be02ed3c3 (do_stddev_and_variance+0x293)
[force_exit_all] #2 0x7f3be02ed11a (SQLstddev_samp+0x4a)
[force_exit_all] #3 0x7f3be075129f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7f3be0756933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7f3be15d88a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7f3be00f3609 (start_thread+0xd9)
[force_exit_all] #7 0x7f3be0016133 (clone+0x43)
*/

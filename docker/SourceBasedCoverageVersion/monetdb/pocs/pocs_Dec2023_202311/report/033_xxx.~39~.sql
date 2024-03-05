CREATE TABLE v0 ( v2 , v1 ) as ( select i , cast ( i as string ) from generate_series ( 1 , 1000 ) as t ( i ) );
 INSERT INTO v0 ( v1 ) SELECT v0 . v2 FROM v0 , v0 AS sum_f1;
 DELETE FROM v0 WHERE ( 10 );
 SELECT count ( v1 ) FROM v0 WHERE v2 IN ( SELECT ( row_number ( ) OVER ( ) ) FROM v0 ) ;  
/*
[force_exit_all] #0 0x7f0194e3db82 (mat_join2+0x582)
[force_exit_all] #1 0x7f0194e31582 (OPTmergetableImplementation+0x36d2)
[force_exit_all] #2 0x7f0194e557a2 (OPTwrapper+0x2c2)
[force_exit_all] #3 0x7f0194c1da7f (optimizeMALBlock+0x1cf)
[force_exit_all] #4 0x7f0194707b63 (SQLoptimizeQuery+0x353)
[force_exit_all] #5 0x7f01946a163d (SQLparser+0x10dd)
[force_exit_all] #6 0x7f019469fcbc (SQLengine_+0xa5c)
[force_exit_all] #7 0x7f019469d4fe (SQLengine+0x3e)
[force_exit_all] #8 0x7f0194c1b2cf (runScenario+0x6f)
[force_exit_all] #9 0x7f0194c1c4de (MSscheduleClient+0xb6e)
[force_exit_all] #10 0x7f0194d53182 (doChallenge+0x132)
[force_exit_all] #11 0x7f0195a7c8a7 (thread_starter+0xc7)
[force_exit_all] #12 0x7f0194597609 (start_thread+0xd9)
[force_exit_all] #13 0x7f01944ba133 (clone+0x43)
*/

CREATE TABLE v0 ( v1 VARCHAR ( 5 ) );
 SELECT v1 , CASE WHEN COUNT ( * ) > 0 THEN 34 ELSE 222 END AS result FROM v0 GROUP BY CUBE ( v1 , v1 ) ;  
/*
[force_exit_all] #0 0x7efdac66cd8d (mvc_row_result_wrap+0x7bd)
[force_exit_all] #1 0x7efdacbdf29f (runMALsequence+0xf0f)
[force_exit_all] #2 0x7efdacbddf3e (runMAL+0xee)
[force_exit_all] #3 0x7efdac68bbf2 (SQLrun+0x142)
[force_exit_all] #4 0x7efdac68d6b9 (SQLengineIntern+0xc9)
[force_exit_all] #5 0x7efdac68a399 (SQLengine_+0x1139)
[force_exit_all] #6 0x7efdac6874fe (SQLengine+0x3e)
[force_exit_all] #7 0x7efdacc052cf (runScenario+0x6f)
[force_exit_all] #8 0x7efdacc064de (MSscheduleClient+0xb6e)
[force_exit_all] #9 0x7efdacd3d182 (doChallenge+0x132)
[force_exit_all] #10 0x7efdada668a7 (thread_starter+0xc7)
[force_exit_all] #11 0x7efdac581609 (start_thread+0xd9)
[force_exit_all] #12 0x7efdac4a4133 (clone+0x43)
*/

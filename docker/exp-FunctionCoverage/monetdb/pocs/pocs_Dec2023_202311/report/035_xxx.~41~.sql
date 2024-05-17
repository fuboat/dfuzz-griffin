CREATE TABLE v0 ( v1 oid );
 INSERT INTO v0 VALUES ( 2 );
 SELECT v1 FROM v0 WHERE 10 <= ANY ( ( SELECT 10 WHERE v1 = v1 ) ) ;  
/*
[force_exit_all] #0 0x7f67d56e45ba (mvc_export_head+0x29da)
[force_exit_all] #1 0x7f67d56e0303 (mvc_export_result+0xf33)
[force_exit_all] #2 0x7f67d56579d2 (mvc_table_result_wrap+0xd42)
[force_exit_all] #3 0x7f67d5bc729f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7f67d5bc5f3e (runMAL+0xee)
[force_exit_all] #5 0x7f67d5673bf2 (SQLrun+0x142)
[force_exit_all] #6 0x7f67d56756b9 (SQLengineIntern+0xc9)
[force_exit_all] #7 0x7f67d5672399 (SQLengine_+0x1139)
[force_exit_all] #8 0x7f67d566f4fe (SQLengine+0x3e)
[force_exit_all] #9 0x7f67d5bed2cf (runScenario+0x6f)
[force_exit_all] #10 0x7f67d5bee4de (MSscheduleClient+0xb6e)
[force_exit_all] #11 0x7f67d5d25182 (doChallenge+0x132)
[force_exit_all] #12 0x7f67d6a4e8a7 (thread_starter+0xc7)
[force_exit_all] #13 0x7f67d5569609 (start_thread+0xd9)
[force_exit_all] #14 0x7f67d548c133 (clone+0x43)
*/

CREATE TABLE v0 ( v1 VARCHAR ( 55 ) ) ; 
 INSERT INTO v0 SELECT 1 FROM v0 GROUP BY cube ( v1 , v1 , v1 ) , ( ) ;  
/*
[force_exit_all] #0 0x7f3ddf690584 (rel_groupings+0x494)
[force_exit_all] #1 0x7f3ddf68e427 (rel_select_exp+0x337)
[force_exit_all] #2 0x7f3ddf685c20 (rel_subquery+0x5f0)
[force_exit_all] #3 0x7f3ddf6981f3 (rel_updates+0x15d3)
[force_exit_all] #4 0x7f3ddf66ce1d (rel_semantic+0x4ed)
[force_exit_all] #5 0x7f3ddf461cf3 (sql_symbol2relation+0x93)
[force_exit_all] #6 0x7f3ddf48eb84 (SQLparser+0x624)
[force_exit_all] #7 0x7f3ddf48dcbc (SQLengine_+0xa5c)
[force_exit_all] #8 0x7f3ddf48b4fe (SQLengine+0x3e)
[force_exit_all] #9 0x7f3ddfa092cf (runScenario+0x6f)
[force_exit_all] #10 0x7f3ddfa0a4de (MSscheduleClient+0xb6e)
[force_exit_all] #11 0x7f3ddfb41182 (doChallenge+0x132)
[force_exit_all] #12 0x7f3de086a8a7 (thread_starter+0xc7)
[force_exit_all] #13 0x7f3ddf385609 (start_thread+0xd9)
[force_exit_all] #14 0x7f3ddf2a8133 (clone+0x43)
*/

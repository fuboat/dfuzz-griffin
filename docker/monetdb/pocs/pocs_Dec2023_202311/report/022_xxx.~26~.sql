CREATE TABLE v0 ( v1 VARCHAR ( 217 ) );
 UPDATE v0 SET v1 = ( SELECT ( v1 IN ( SELECT COUNT ( * ) WHERE v1 = 1 ) ) AS new_column ) ;  
/*
[force_exit_all] #0 0x7f63fe6362c0 (exp_atom+0x80)
[force_exit_all] #1 0x7f63fe667f1f (rewrite_fix_count+0x2ef)
[force_exit_all] #2 0x7f63fe655c97 (rel_visitor_bottomup+0x3e7)
[force_exit_all] #3 0x7f63fe655b87 (rel_visitor_bottomup+0x2d7)
[force_exit_all] #4 0x7f63fe655b28 (rel_visitor_bottomup+0x278)
[force_exit_all] #5 0x7f63fe655b87 (rel_visitor_bottomup+0x2d7)
[force_exit_all] #6 0x7f63fe655b87 (rel_visitor_bottomup+0x2d7)
[force_exit_all] #7 0x7f63fe655b28 (rel_visitor_bottomup+0x278)
[force_exit_all] #8 0x7f63fe660b28 (rel_unnest+0xe8)
[force_exit_all] #9 0x7f63fe5dceef (sql_processrelation+0x4f)
[force_exit_all] #10 0x7f63fe3e6e1b (sql_symbol2relation+0x1bb)
[force_exit_all] #11 0x7f63fe413b84 (SQLparser+0x624)
[force_exit_all] #12 0x7f63fe412cbc (SQLengine_+0xa5c)
[force_exit_all] #13 0x7f63fe4104fe (SQLengine+0x3e)
[force_exit_all] #14 0x7f63fe98e2cf (runScenario+0x6f)
[force_exit_all] #15 0x7f63fe98f4de (MSscheduleClient+0xb6e)
[force_exit_all] #16 0x7f63feac6182 (doChallenge+0x132)
[force_exit_all] #17 0x7f63ff7ef8a7 (thread_starter+0xc7)
[force_exit_all] #18 0x7f63fe30a609 (start_thread+0xd9)
[force_exit_all] #19 0x7f63fe22d133 (clone+0x43)
*/

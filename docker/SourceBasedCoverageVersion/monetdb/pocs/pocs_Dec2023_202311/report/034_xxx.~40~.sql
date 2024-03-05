 CREATE MERGE TABLE a (b int, subtable2 varchar(32)) PARTITION BY VALUES ON (b)  ;
 CREATE MERGE TABLE t1 (c int, d varchar(32)) PARTITION BY RANGE ON (c)  ;
 CREATE TABLE id (t1907060_1 int, age varchar(32))  ;
 ALTER TABLE a ADD TABLE id AS PARTITION IN ('1', '2', '3')  ;
 ALTER TABLE t1 ADD TABLE a AS PARTITION FROM '0' TO '100'  ;
 SELECT c, d FROM t1 ; 
/*
[force_exit_all] #0 0x7eff4132d1ff (merge_table_prune_and_unionize+0x2df)
[force_exit_all] #1 0x7eff4132ee82 (merge_table_prune_and_unionize+0x1f62)
[force_exit_all] #2 0x7eff4132cdd5 (rel_merge_table_rewrite_+0x6e5)
[force_exit_all] #3 0x7eff413081ef (rel_visitor_topdown+0x27f)
[force_exit_all] #4 0x7eff413085a5 (rel_visitor_topdown+0x635)
[force_exit_all] #5 0x7eff4132bb5b (rel_merge_table_rewrite+0x3b)
[force_exit_all] #6 0x7eff4132c2da (rel_optimizer+0x75a)
[force_exit_all] #7 0x7eff4128ff22 (sql_processrelation+0x82)
[force_exit_all] #8 0x7eff41099e1b (sql_symbol2relation+0x1bb)
[force_exit_all] #9 0x7eff410c6b84 (SQLparser+0x624)
[force_exit_all] #10 0x7eff410c5cbc (SQLengine_+0xa5c)
[force_exit_all] #11 0x7eff410c34fe (SQLengine+0x3e)
[force_exit_all] #12 0x7eff416412cf (runScenario+0x6f)
[force_exit_all] #13 0x7eff416424de (MSscheduleClient+0xb6e)
[force_exit_all] #14 0x7eff41779182 (doChallenge+0x132)
[force_exit_all] #15 0x7eff424a28a7 (thread_starter+0xc7)
[force_exit_all] #16 0x7eff40fbd609 (start_thread+0xd9)
[force_exit_all] #17 0x7eff40ee0133 (clone+0x43)
*/

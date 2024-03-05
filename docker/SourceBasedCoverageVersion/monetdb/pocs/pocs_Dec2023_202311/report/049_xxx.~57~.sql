 CREATE MERGE TABLE t_base (dt_uom int, subtable1 varchar(32)) PARTITION BY VALUES ON (dt_uom)  ;
 CREATE TABLE a (b int, subtable2 varchar(32))  ;
 ALTER TABLE t_base ADD TABLE a AS PARTITION IN ('1', '2', '3')  ;
 with "v1" as (select 1 as "c1")      delete from "t_base" where "t_base"."dt_uom" in (select "c1" from "v1")  ; 
/*
[force_exit_all] #0 0x7fdb4fda7b85 (stmt_bat+0x45)
[force_exit_all] #1 0x7fdb4fd8cd4a (stmt_col+0x4a)
[force_exit_all] #2 0x7fdb4fd7b0a0 (subrel_bin+0x300)
[force_exit_all] #3 0x7fdb4fd7b94d (subrel_bin+0xbad)
[force_exit_all] #4 0x7fdb4fd88ac9 (rel2bin_project+0x1f9)
[force_exit_all] #5 0x7fdb4fd7ba39 (subrel_bin+0xc99)
[force_exit_all] #6 0x7fdb4fd8c9e1 (rel2bin_delete+0xa1)
[force_exit_all] #7 0x7fdb4fd7bee0 (subrel_bin+0x1140)
[force_exit_all] #8 0x7fdb4fd7ac39 (output_rel_bin+0xb9)
[force_exit_all] #9 0x7fdb4fdc5f1f (backend_dumpstmt_body+0x2cf)
[force_exit_all] #10 0x7fdb4fdc5b62 (backend_dumpstmt+0x192)
[force_exit_all] #11 0x7fdb4fd633ac (SQLparser+0xe4c)
[force_exit_all] #12 0x7fdb4fd61cbc (SQLengine_+0xa5c)
[force_exit_all] #13 0x7fdb4fd5f4fe (SQLengine+0x3e)
[force_exit_all] #14 0x7fdb502dd2cf (runScenario+0x6f)
[force_exit_all] #15 0x7fdb502de4de (MSscheduleClient+0xb6e)
[force_exit_all] #16 0x7fdb50415182 (doChallenge+0x132)
[force_exit_all] #17 0x7fdb5113e8a7 (thread_starter+0xc7)
[force_exit_all] #18 0x7fdb4fc59609 (start_thread+0xd9)
[force_exit_all] #19 0x7fdb4fb7c133 (clone+0x43)
*/

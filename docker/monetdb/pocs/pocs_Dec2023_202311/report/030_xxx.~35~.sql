 CREATE MERGE TABLE t_base (dt_uom int, subtable1 int, a varchar(32), b real) PARTITION BY VALUES ON (a)  ;
 start transaction  ;
 ALTER TABLE t_base DROP COLUMN subtable1  ;
 ALTER TABLE nexttest DROP COLUMN cc  ; 
/*
[force_exit_all] #0 0x7f8ba1bce2de (gc_col+0xae)
[force_exit_all] #1 0x7f8ba1bcfeb5 (tc_gc_drop_col+0x35)
[force_exit_all] #2 0x7f8ba1b74e2d (sql_trans_rollback+0x48d)
[force_exit_all] #3 0x7f8ba1b88e02 (sql_trans_end+0x152)
[force_exit_all] #4 0x7f8ba1c0142d (mvc_rollback+0x4ad)
[force_exit_all] #5 0x7f8ba1c00444 (mvc_commit+0x254)
[force_exit_all] #6 0x7f8ba1a75b8c (SQLtransaction_commit+0x16c)
[force_exit_all] #7 0x7f8ba1f8829f (runMALsequence+0xf0f)
[force_exit_all] #8 0x7f8ba1f86f3e (runMAL+0xee)
[force_exit_all] #9 0x7f8ba1a34bf2 (SQLrun+0x142)
[force_exit_all] #10 0x7f8ba1a366b9 (SQLengineIntern+0xc9)
[force_exit_all] #11 0x7f8ba1a33399 (SQLengine_+0x1139)
[force_exit_all] #12 0x7f8ba1a304fe (SQLengine+0x3e)
[force_exit_all] #13 0x7f8ba1fae2cf (runScenario+0x6f)
[force_exit_all] #14 0x7f8ba1faf4de (MSscheduleClient+0xb6e)
[force_exit_all] #15 0x7f8ba20e6182 (doChallenge+0x132)
[force_exit_all] #16 0x7f8ba2e0f8a7 (thread_starter+0xc7)
[force_exit_all] #17 0x7f8ba192a609 (start_thread+0xd9)
[force_exit_all] #18 0x7f8ba184d133 (clone+0x43)
*/

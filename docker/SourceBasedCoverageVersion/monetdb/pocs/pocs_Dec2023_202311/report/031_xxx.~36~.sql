 CREATE MERGE TABLE t_base (dt_uom int PRIMARY KEY, subtable1 varchar(32)) PARTITION BY RANGE ON (dt_uom)  ;
 ALTER TABLE t_base ADD FOREIGN KEY (dt_uom) REFERENCES t_base (dt_uom)  ; 
/*
[force_exit_all] #0 0x7f91414eac2e (gc_idx+0xae)
[force_exit_all] #1 0x7f91414ec135 (tc_gc_drop_idx+0x35)
[force_exit_all] #2 0x7f9141490e2d (sql_trans_rollback+0x48d)
[force_exit_all] #3 0x7f91414a4e02 (sql_trans_end+0x152)
[force_exit_all] #4 0x7f914151d42d (mvc_rollback+0x4ad)
[force_exit_all] #5 0x7f914134e73f (SQLengine_+0x4df)
[force_exit_all] #6 0x7f914134c4fe (SQLengine+0x3e)
[force_exit_all] #7 0x7f91418ca2cf (runScenario+0x6f)
[force_exit_all] #8 0x7f91418cb4de (MSscheduleClient+0xb6e)
[force_exit_all] #9 0x7f9141a02182 (doChallenge+0x132)
[force_exit_all] #10 0x7f914272b8a7 (thread_starter+0xc7)
[force_exit_all] #11 0x7f9141246609 (start_thread+0xd9)
[force_exit_all] #12 0x7f9141169133 (clone+0x43)
*/

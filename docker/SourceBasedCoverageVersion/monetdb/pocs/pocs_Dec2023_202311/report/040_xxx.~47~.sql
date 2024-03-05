 CREATE TABLE subtable1 (a int)  ;
 CREATE MERGE TABLE b (subtable2 int, t1 varchar(32)) PARTITION BY RANGE ON (t1)  ;
 ALTER TABLE b ADD TABLE subtable1 AS PARTITION FROM RANGE MINVALUE TO 2  ; 
/*
[force_exit_all] #0 0x7f3bdc4d6cf5 (rel_base_bind_colnr+0x95)
[force_exit_all] #1 0x7f3bdc549525 (rel_generate_anti_expression+0xe5)
[force_exit_all] #2 0x7f3bdc545a14 (create_range_partition_anti_rel+0xb4)
[force_exit_all] #3 0x7f3bdc5455d5 (rel_alter_table_add_partition_range+0x4e5)
[force_exit_all] #4 0x7f3bdc4a93d2 (rel_schemas+0x55d2)
[force_exit_all] #5 0x7f3bdc46ddf9 (rel_semantic+0x4c9)
[force_exit_all] #6 0x7f3bdc262cf3 (sql_symbol2relation+0x93)
[force_exit_all] #7 0x7f3bdc28fb84 (SQLparser+0x624)
[force_exit_all] #8 0x7f3bdc28ecbc (SQLengine_+0xa5c)
[force_exit_all] #9 0x7f3bdc28c4fe (SQLengine+0x3e)
[force_exit_all] #10 0x7f3bdc80a2cf (runScenario+0x6f)
[force_exit_all] #11 0x7f3bdc80b4de (MSscheduleClient+0xb6e)
[force_exit_all] #12 0x7f3bdc942182 (doChallenge+0x132)
[force_exit_all] #13 0x7f3bdd66b8a7 (thread_starter+0xc7)
[force_exit_all] #14 0x7f3bdc186609 (start_thread+0xd9)
[force_exit_all] #15 0x7f3bdc0a9133 (clone+0x43)
*/

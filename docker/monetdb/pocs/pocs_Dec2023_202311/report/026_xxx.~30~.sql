 CREATE MERGE TABLE testagain (a int, b varchar(32)) PARTITION BY VALUES ON (a)  ;
 CREATE TABLE sublimits2 (a int, b varchar(32))  ;
 ALTER TABLE testagain ADD TABLE sublimits2 AS PARTITION IN (-100 * 2, '-90', '120', addtwo(55), 11.2)  ; 
/*
[force_exit_all] #0 0x7fbf9bc5b7e9 (exp_values_set_supertype+0x119)
[force_exit_all] #1 0x7fbf9bcdd540 (rel_alter_table_add_partition_list+0x210)
[force_exit_all] #2 0x7fbf9bc40497 (rel_schemas+0x5697)
[force_exit_all] #3 0x7fbf9bc04df9 (rel_semantic+0x4c9)
[force_exit_all] #4 0x7fbf9b9f9cf3 (sql_symbol2relation+0x93)
[force_exit_all] #5 0x7fbf9ba26b84 (SQLparser+0x624)
[force_exit_all] #6 0x7fbf9ba25cbc (SQLengine_+0xa5c)
[force_exit_all] #7 0x7fbf9ba234fe (SQLengine+0x3e)
[force_exit_all] #8 0x7fbf9bfa12cf (runScenario+0x6f)
[force_exit_all] #9 0x7fbf9bfa24de (MSscheduleClient+0xb6e)
[force_exit_all] #10 0x7fbf9c0d9182 (doChallenge+0x132)
[force_exit_all] #11 0x7fbf9ce028a7 (thread_starter+0xc7)
[force_exit_all] #12 0x7fbf9b91d609 (start_thread+0xd9)
[force_exit_all] #13 0x7fbf9b840133 (clone+0x43)
*/

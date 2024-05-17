 create table t1 (id int, age varchar(1024))  ;
 create trigger t1_id_pkey 	after insert on t1 referencing new row new_row 	for each row insert into t1 values(1, 'insert_new_row')  ;
 START TRANSACTION  ;
 drop trigger t1_id_pkey  ;
 ROLLBACK  ;
 create trigger v1 	after update on t1 referencing new table as new_table new row as new_row 	for each row insert into t1 values(4, 'insert_new_table_new_row')  ;
 create trigger decimals 	after delete on t1 	for each row insert into t1 values(3, 'delete_new_row_new_table')  ; 
/*
[force_exit_all] #0 0x7f850c1f33f0 (pthread_rwlock_rdlock+0x10)
[force_exit_all] #1 0x7f850c458df3 (find_id+0x53)
[force_exit_all] #2 0x7f850c458c27 (os_find_id+0x47)
[force_exit_all] #3 0x7f850c44b02e (sql_trans_drop_trigger+0x4e)
[force_exit_all] #4 0x7f850c4531da (sql_trans_drop_all_dependencies+0x44a)
[force_exit_all] #5 0x7f850c445a72 (sys_drop_column+0x392)
[force_exit_all] #6 0x7f850c4442a5 (sys_drop_table+0x7d5)
[force_exit_all] #7 0x7f850c43edae (sql_trans_drop_schema+0x36e)
[force_exit_all] #8 0x7f850c4c6c9c (mvc_drop_schema+0xec)
[force_exit_all] #9 0x7f850c32fc2e (SQLdrop_schema+0x30e)
[force_exit_all] #10 0x7f850c84c29f (runMALsequence+0xf0f)
[force_exit_all] #11 0x7f850c84af3e (runMAL+0xee)
[force_exit_all] #12 0x7f850c2f8bf2 (SQLrun+0x142)
[force_exit_all] #13 0x7f850c2fa6b9 (SQLengineIntern+0xc9)
[force_exit_all] #14 0x7f850c2f7399 (SQLengine_+0x1139)
[force_exit_all] #15 0x7f850c2f44fe (SQLengine+0x3e)
[force_exit_all] #16 0x7f850c8722cf (runScenario+0x6f)
[force_exit_all] #17 0x7f850c8734de (MSscheduleClient+0xb6e)
[force_exit_all] #18 0x7f850c9aa182 (doChallenge+0x132)
[force_exit_all] #19 0x7f850d6d38a7 (thread_starter+0xc7)
[force_exit_all] #20 0x7f850c1ee609 (start_thread+0xd9)
[force_exit_all] #21 0x7f850c111133 (clone+0x43)
*/

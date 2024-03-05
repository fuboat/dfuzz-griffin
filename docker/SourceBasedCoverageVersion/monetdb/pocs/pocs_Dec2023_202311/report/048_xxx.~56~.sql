 create table subtable1 (a int, b varchar(1024))  ;
 create trigger subtable2 	after update on subtable1 referencing new as new_row 	for each row insert into subtable1 values(2, 'update_new_row')  ;
 START TRANSACTION  ;
 drop trigger subtable2  ;
 ROLLBACK  ;
 create trigger t3 	after delete on subtable1 	for each row insert into subtable1 values(2, 'delete_new_row')  ;
 create trigger id 	after insert on subtable1 referencing new row new_row 	for each row insert into subtable1 values(1, 'insert_new_row')  ;
  ; 
/*
[force_exit_all] #0 0x7f385d3de022 (sql_trans_drop_trigger+0x42)
[force_exit_all] #1 0x7f385d3e61da (sql_trans_drop_all_dependencies+0x44a)
[force_exit_all] #2 0x7f385d3d8a72 (sys_drop_column+0x392)
[force_exit_all] #3 0x7f385d3d72a5 (sys_drop_table+0x7d5)
[force_exit_all] #4 0x7f385d3d1dae (sql_trans_drop_schema+0x36e)
[force_exit_all] #5 0x7f385d459c9c (mvc_drop_schema+0xec)
[force_exit_all] #6 0x7f385d2c2c2e (SQLdrop_schema+0x30e)
[force_exit_all] #7 0x7f385d7df29f (runMALsequence+0xf0f)
[force_exit_all] #8 0x7f385d7ddf3e (runMAL+0xee)
[force_exit_all] #9 0x7f385d28bbf2 (SQLrun+0x142)
[force_exit_all] #10 0x7f385d28d6b9 (SQLengineIntern+0xc9)
[force_exit_all] #11 0x7f385d28a399 (SQLengine_+0x1139)
[force_exit_all] #12 0x7f385d2874fe (SQLengine+0x3e)
[force_exit_all] #13 0x7f385d8052cf (runScenario+0x6f)
[force_exit_all] #14 0x7f385d8064de (MSscheduleClient+0xb6e)
[force_exit_all] #15 0x7f385d93d182 (doChallenge+0x132)
[force_exit_all] #16 0x7f385e6668a7 (thread_starter+0xc7)
[force_exit_all] #17 0x7f385d181609 (start_thread+0xd9)
[force_exit_all] #18 0x7f385d0a4133 (clone+0x43)
*/

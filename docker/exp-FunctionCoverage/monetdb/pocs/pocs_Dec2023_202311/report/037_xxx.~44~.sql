 create table t1(id int, name varchar(32))  ;
 create trigger t2 	after update on t1 referencing new table as new_table new table as new_table 	for each row insert into t1 values(2, 'insert_new__new_table')  ;
 create or replace trigger t2 	after delete on t1 referencing old row as "del" 	delete from t1 where t1.id = id  ;
 drop table t1 cascade  ;
 drop trigger t2  ; 
/*
[force_exit_all] #0 0x7f12cf24524d (ol_find_name+0xbd)
[force_exit_all] #1 0x7f12cf23517b (sql_trans_drop_trigger+0x19b)
[force_exit_all] #2 0x7f12cf2b19c7 (mvc_drop_trigger+0xd7)
[force_exit_all] #3 0x7f12cf11eadc (SQLdrop_trigger+0x16c)
[force_exit_all] #4 0x7f12cf63629f (runMALsequence+0xf0f)
[force_exit_all] #5 0x7f12cf634f3e (runMAL+0xee)
[force_exit_all] #6 0x7f12cf0e2bf2 (SQLrun+0x142)
[force_exit_all] #7 0x7f12cf0e46b9 (SQLengineIntern+0xc9)
[force_exit_all] #8 0x7f12cf0e1399 (SQLengine_+0x1139)
[force_exit_all] #9 0x7f12cf0de4fe (SQLengine+0x3e)
[force_exit_all] #10 0x7f12cf65c2cf (runScenario+0x6f)
[force_exit_all] #11 0x7f12cf65d4de (MSscheduleClient+0xb6e)
[force_exit_all] #12 0x7f12cf794182 (doChallenge+0x132)
[force_exit_all] #13 0x7f12d04bd8a7 (thread_starter+0xc7)
[force_exit_all] #14 0x7f12cefd8609 (start_thread+0xd9)
[force_exit_all] #15 0x7f12ceefb133 (clone+0x43)
*/

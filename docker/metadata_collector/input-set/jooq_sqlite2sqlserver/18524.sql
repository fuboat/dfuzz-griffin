begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a int not null, b text, c text, d int, primary key (a));
insert into t1 values (1, 'odd', 'one', 1);
insert into t1 values (2, 'even', 'two', 2);
insert into t1 values (3, 'odd', 'three', 3);
insert into t1 values (4, 'even', 'four', 4);
insert into t1 values (5, 'odd', 'five', 5);
insert into t1 values (6, 'even', 'six', 6);

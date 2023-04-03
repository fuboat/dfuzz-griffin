begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a int, b int);
insert into t1 values (1, 1);
insert into t1 values (2, 2);
insert into t1 values (3, 3);
insert into t1 values (4, 4);
insert into t1 values (5, 5);

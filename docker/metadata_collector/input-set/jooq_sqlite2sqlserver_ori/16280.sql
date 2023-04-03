begin try drop view v1 end try begin catch if error_number() != 3701 throw; end catch;
create view v1 as select a, b from t1;
create table t1 (x other, a other, b other, c other);
insert into t1 values (1, 2, 3, 4);
insert into t1 values (4, 5, 6, 7);
insert into t1 values (7, 8, 9, 10);
select * from v1 order by a;

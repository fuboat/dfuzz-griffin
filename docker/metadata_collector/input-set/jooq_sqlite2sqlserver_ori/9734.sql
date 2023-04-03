begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a other, b other);
insert into t1 values (1, 2);
insert into t1 values (3, 4);
insert into t1 select (a + 4), (b + 4) from t1;
insert into t1 select (a + 8), (b + 8) from t1;
select rowid, a, b from t1;
select rowid, a, b from t1;

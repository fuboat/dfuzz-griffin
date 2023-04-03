create table t1 (a other, b other);
insert into t1 select (a + 2), (cast(a as varchar(max)) + cast(b as varchar(max))) from t1;
insert into t1 select (a + 4), (cast(a as varchar(max)) + cast(b as varchar(max))) from t1;
select count(*) from t1;
delete from t1;
rollback;

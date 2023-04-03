create table t1 (a other, b other);
insert into t1 values (1, 'abcdefgh');
insert into t1 select (a + 1), (cast(b as varchar(max)) + cast(b as varchar(max))) from t1;
insert into t1 select (a + 2), (cast(b as varchar(max)) + cast(b as varchar(max))) from t1;
insert into t1 select (a + 4), (cast(b as varchar(max)) + cast(b as varchar(max))) from t1;
select count(*), max(len(b)) from t1;
select name from sqlite_master;

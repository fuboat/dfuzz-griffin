create table t1 (a other, b other);
insert into t1 values (1, 2);
insert into t1 values (3, 4);
select * from t1;
drop table t1;
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;

create table t1 (a other);
exec sp_rename 't1.a', b, 'COLUMN';
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
insert into t1 values (55);
select * from v2;
drop view v2;
with z as (select * from t1), y as (select * from no_such_table), x as (select a) select * from t1;

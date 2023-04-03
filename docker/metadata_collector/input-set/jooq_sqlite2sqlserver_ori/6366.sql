create table t1 (a other, b other, c other, d other);
create view v1 as select * from t1 where (a = 1 or 1 = 0);
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master where name = 'v1';

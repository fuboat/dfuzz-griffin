create table t1 (a other, b other, c other);
create table t2 (a other, b other, c other);
create view v1 as select * from t1 where (1 = 0 or t1.a = 5);
exec sp_rename t2, t3;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master where name = 'v1';

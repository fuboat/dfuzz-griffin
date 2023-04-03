create table t1 (x other);
exec sp_rename t1, t3;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master;
insert into t3 (x) values (123);
select * from t2;
insert into t3 (x) values ('xyz');

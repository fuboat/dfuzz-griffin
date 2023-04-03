create table t1 (x TEXT);
create table t2 (c TEXT);
exec sp_rename t2, t3;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

create table t1 (x other);
create table t2 (c other);
exec sp_rename t2, t3;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

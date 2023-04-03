create table t1 (x other);
create table t3 (y other);
create table t4 (z other);
exec sp_rename t1, t2;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

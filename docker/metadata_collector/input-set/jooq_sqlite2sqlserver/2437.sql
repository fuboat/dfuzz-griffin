create table t1 (x TEXT);
create table t3 (y TEXT);
create table t4 (z TEXT);
exec sp_rename t1, t2;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

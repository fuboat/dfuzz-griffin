create table t1 (a other, b other, c other, d other);
exec sp_rename t1, t2;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

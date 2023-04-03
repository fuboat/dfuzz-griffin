create table t1 (a TEXT, b TEXT, c TEXT, d TEXT);
exec sp_rename t1, t2;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

create table t1 (a other, b other, c other);
create table t2 (a other, b other, c other);
exec sp_rename t1, t1x;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master where name = 'r1';

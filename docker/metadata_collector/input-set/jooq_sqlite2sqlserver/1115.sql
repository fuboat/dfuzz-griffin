drop trigger b;
exec sp_rename t1, t1x;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master where name = 'b';

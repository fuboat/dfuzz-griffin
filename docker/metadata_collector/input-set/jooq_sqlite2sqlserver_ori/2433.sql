create table v0 (v1 other);
create table v2 (v3 int, unique (v3));
drop trigger x;
exec sp_rename v0, xyz;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master where type = 'trigger';

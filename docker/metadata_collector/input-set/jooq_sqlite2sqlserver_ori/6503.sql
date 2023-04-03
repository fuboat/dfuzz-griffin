create table sqlite1234 (id int);
exec sp_rename sqlite1234, User;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select name, sql from sqlite_master where sql is not null;

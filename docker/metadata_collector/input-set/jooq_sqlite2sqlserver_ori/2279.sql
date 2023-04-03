select name from sqlite_master where type = 'table' order by name;
select name from sqlite_master where type = 'table' order by name;
begin transaction;
rollback;
select top 1 rowid from sqlite_master;
rollback;

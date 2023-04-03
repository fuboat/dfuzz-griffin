commit;
select name, type, sql from sqlite_master order by name;
select name from sqlite_master where type = 'table' order by name;
select count(*) from sqlite_master;
select name, type, sql from sqlite_master order by name;
select name from sqlite_master where type = 'table' order by name;

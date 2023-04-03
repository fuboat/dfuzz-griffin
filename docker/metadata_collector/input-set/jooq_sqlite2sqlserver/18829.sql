select name from sqlite_master order by 1;
create table t2152b (x TEXT, y TEXT);
drop table t2152b;
create table treal (a TEXT, b TEXT, c TEXT);
begin try create table treal (treal TEXT) end try begin catch if error_number() != 2714 throw; end catch;
drop table treal;
select name from sqlite_master order by 1;
create table treal (a TEXT, b TEXT, c TEXT);

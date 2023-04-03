select name from sqlite_master order by 1;
create table t2152b (x other, y other);
drop table t2152b;
create table treal (a other, b other, c other);
begin try create table treal (treal other) end try begin catch if error_number() != 2714 throw; end catch;
drop table treal;
select name from sqlite_master order by 1;
create table treal (a other, b other, c other);

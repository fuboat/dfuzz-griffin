begin try create table test2 (x other, y other) end try begin catch if error_number() != 2714 throw; end catch;
begin try create table test2 (x UNIQUE, y text not null, primary key (y)) end try begin catch if error_number() != 2714 throw; end catch;
drop table test2;
select name from sqlite_master where type <> 'meta';
create table test2 (one text);
create index test3 on test2(one);

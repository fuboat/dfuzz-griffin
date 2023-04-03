select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
begin try create global temporary table a (b other) end try begin catch if error_number() != 2714 throw; end catch;
select * from [temp].sqlite_master where (tbl_name = 'a' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'a' and type <> 'trigger') order by rowid;
delete from a;
insert into a select * from a;

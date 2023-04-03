begin try drop table temp.out end try begin catch if error_number() != 3701 throw; end catch;
create global temporary table out ([seq] other, [name] other, [unique] other, [origin] other, [partial] other);
select * from [temp].sqlite_master where (tbl_name = 'out' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'out' and type <> 'trigger') order by rowid;
select name, [origin] from out order by name desc;

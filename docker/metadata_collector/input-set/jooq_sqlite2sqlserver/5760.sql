begin try drop table t2 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (id ANY not null, x text, primary key (id));
insert into t1 values (1, 2), ('three', 'four'), (0x5555, 'six'), (null, 'eight');
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

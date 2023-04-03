begin try drop table [t1] end try begin catch if error_number() != 3701 throw; end catch;
create table [t1] ([c] bigint, [a] int) engine innodb; create index [t1_c_idx] on [t1]([c]);;
insert into [t1] values (2, 2);
delete from [t1] from [t1] [a], [t1] where [a].[a] = [t1].[c];
drop table [t1];

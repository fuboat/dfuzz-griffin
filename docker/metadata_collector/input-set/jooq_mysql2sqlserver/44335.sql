select lower(convert(varchar(32), hashbytes('MD5', cast(replicate('X', 16777216) as varchar(max))), 2));
begin try drop table test_table end try begin catch if error_number() != 3701 throw; end catch;
create table test_table (col1 int);
insert into test_table values (10), (20), (30);
select * from test_table;
drop table test_table;
begin try drop table test_table end try begin catch if error_number() != 3701 throw; end catch;
create table test_table (col1 int);
insert into test_table values (10), (20), (30);

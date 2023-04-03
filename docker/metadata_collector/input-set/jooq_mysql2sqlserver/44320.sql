begin try drop table test_table end try begin catch if error_number() != 3701 throw; end catch;
create table test_table (id int);
insert into test_table values (10);
update test_table set id = 20 where id = 10;
select * from test_table;
begin try drop table test_table end try begin catch if error_number() != 3701 throw; end catch;

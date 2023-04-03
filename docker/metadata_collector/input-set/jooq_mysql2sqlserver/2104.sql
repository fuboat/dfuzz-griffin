begin try drop table test.t1_my_table end try begin catch if error_number() != 3701 throw; end catch;
select table_name from information_schema.table_constraints where table_name like 't1_my_table%';
select table_name from information_schema.table_constraints where table_name like 't1_my_table%';
select table_schema, table_name from information_schema.table_constraints where table_name = 't1_my_tablex';
select table_name from information_schema.table_constraints where table_name = 't1_my_tablex';
select table_name from information_schema.table_constraints where table_name = 't1_my_tablex';
select table_name from information_schema.table_constraints where table_name = 't1_my_tablex';
select table_name from information_schema.table_constraints where table_name = 't1_my_tablex';
begin try drop table db_datadict.t1 end try begin catch if error_number() != 3701 throw; end catch;

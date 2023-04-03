select count(*) from pragma_function_list;
select distinct name, builtin from pragma_function_list where (name = 'upper' and builtin = 1);
select distinct name, builtin from pragma_function_list where name like 'exter%';
select * from pragma_pragma_list where name = 'pragma_list';

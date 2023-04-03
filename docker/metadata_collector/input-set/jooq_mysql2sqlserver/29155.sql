select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from performance_schema.threads where name like [thread/sql/one_connection];
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.threads where name like [thread/sql/one_connection];
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from performance_schema.threads where name like [thread/sql/one_connection];
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.threads where name like [thread/sql/one_connection];

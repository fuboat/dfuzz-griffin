select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));
select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
select 1 from performance_schema.session_variables where variable_name = [optimizer_trace];
select @@session.myisam_sort_buffer_size;
select case when @@session.myisam_sort_buffer_size > 4294967295 then 1 when not (@@session.myisam_sort_buffer_size > 4294967295) then 0 end;
select case when charindex('semijoin', @@optimizer_switch) > 0 then 1 when not (charindex('semijoin', @@optimizer_switch) > 0) then 0 end;

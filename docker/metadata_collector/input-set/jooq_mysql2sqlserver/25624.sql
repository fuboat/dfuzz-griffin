select case when @@binlog_format like 'ROW' then 1 when not (@@binlog_format like 'ROW') then 0 end;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));
select @@session.myisam_sort_buffer_size;
select case when @@session.myisam_sort_buffer_size > 4294967295 then 1 when not (@@session.myisam_sort_buffer_size > 4294967295) then 0 end;
select case when charindex('semijoin', @@optimizer_switch) > 0 then 1 when not (charindex('semijoin', @@optimizer_switch) > 0) then 0 end;
select case when charindex('materialization', @@optimizer_switch) > 0 then 1 when not (charindex('materialization', @@optimizer_switch) > 0) then 0 end;
select case when charindex('index_condition_pushdown', @@optimizer_switch) > 0 then 1 when not (charindex('index_condition_pushdown', @@optimizer_switch) > 0) then 0 end;
select case when charindex('mrr', @@optimizer_switch) > 0 then 1 when not (charindex('mrr', @@optimizer_switch) > 0) then 0 end;

select count(*) from performance_schema.global_variables where (VARIABLE_NAME = 'THREAD_HANDLING' and VARIABLE_VALUE = 'loaded-dynamically');
select case when (@@have_dynamic_loading = 'YES' and len('semisync_source.so') > 0) then 1 when not (@@have_dynamic_loading = 'YES' and len('semisync_source.so') > 0) then 0 end;
select case when (@@have_dynamic_loading = 'YES' and len('semisync_source.so') > 0) then 1 when not (@@have_dynamic_loading = 'YES' and len('semisync_source.so') > 0) then 0 end;

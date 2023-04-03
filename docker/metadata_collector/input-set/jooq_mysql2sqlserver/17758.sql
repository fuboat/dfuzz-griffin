select case when count(*) <> 0 then 1 when not (count(*) <> 0) then 0 end from performance_schema.global_variables where variable_name = 'lock_order';

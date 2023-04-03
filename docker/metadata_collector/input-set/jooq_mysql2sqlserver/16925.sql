select case when min_value <> max_value then 1 when not (min_value <> max_value) then 0 end from performance_schema.variables_info where variable_name = 'mysqlx_zstd_default_compression_level';

select case when (schema_name() like_regex 'pg_temp') then 1 when not ((schema_name() like_regex 'pg_temp')) then 0 end is_temp_schema;

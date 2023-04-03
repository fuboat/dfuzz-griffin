select case when len(@@global.slow_query_log_file) > 0 then 1 when not (len(@@global.slow_query_log_file) > 0) then 0 end;

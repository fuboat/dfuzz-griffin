select case when failed_count > 0 then 1 when not (failed_count > 0) then 0 end from pg_stat_archiver;

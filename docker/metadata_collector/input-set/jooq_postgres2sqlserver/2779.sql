select case when pid <> 86690 then 1 when not (pid <> 86690) then 0 end from pg_stat_replication where (application_name = 'tap_sub_C' and state = 'streaming');

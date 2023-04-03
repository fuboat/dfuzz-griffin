select case when pid <> 83407 then 1 when not (pid <> 83407) then 0 end from pg_stat_replication where (application_name = 'tap_sub_renamed' and state = 'streaming');

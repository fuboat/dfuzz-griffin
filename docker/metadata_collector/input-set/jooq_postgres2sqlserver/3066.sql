select case when pid <> 86688 then 1 when not (pid <> 86688) then 0 end from pg_stat_replication where (application_name = 'tap_sub_B' and state = 'streaming');

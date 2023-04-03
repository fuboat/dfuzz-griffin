select case when count(1) = 1 then 1 when not (count(1) = 1) then 0 end from pg_stat_replication where application_name = 'standby1';

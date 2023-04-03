select pid from pg_stat_replication where (application_name = 'tap_sub_C' and state = 'streaming');

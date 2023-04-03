select application_name, sync_priority, sync_state from pg_stat_replication order by application_name;

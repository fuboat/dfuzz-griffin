select slot_name, active, case when restart_lsn is null then 1 else 0 end, wal_status, safe_wal_size from pg_replication_slots where slot_name = 'rep1';

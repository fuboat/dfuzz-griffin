select wal_status, case when safe_wal_size is null then 1 else 0 end from pg_replication_slots where slot_name = 'rep1';

select wal_status, case when safe_wal_size <= 0 then 1 when not (safe_wal_size <= 0) then 0 end from pg_replication_slots where slot_name = 'rep1';

select case when exists (select 1 from pg_replication_slots where (slot_name = 'otherdb_slot' and active_pid is not null)) then 1 else 0 end;

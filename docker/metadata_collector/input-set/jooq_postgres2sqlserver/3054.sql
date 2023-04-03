select case when exists (select 1 from pg_replication_slots where (slot_name = 'test_slot' and active_pid is null)) then 1 else 0 end;

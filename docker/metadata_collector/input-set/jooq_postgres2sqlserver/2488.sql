select case when catalog_xmin is not null then 1 else 0 end from pg_replication_slots where slot_name = 'phys_slot';

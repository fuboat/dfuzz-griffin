select case when (xmin is not null and catalog_xmin is null) then 1 else 0 end from pg_catalog.pg_replication_slots where slot_name = 'standby_2';

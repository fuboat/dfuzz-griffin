select case when xmin <> '725' then 1 when not (xmin <> '725') then 0 end from pg_catalog.pg_replication_slots where slot_name = 'standby_1';

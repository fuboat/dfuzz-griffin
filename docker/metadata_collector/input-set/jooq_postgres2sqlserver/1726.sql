select count(*) from pg_catalog.pg_replication_slots where (slot_name = 'tap_sub' and active = 'f');

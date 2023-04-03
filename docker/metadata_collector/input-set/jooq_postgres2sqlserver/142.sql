select plugin, slot_type, datoid, database, active, active_pid, xmin, catalog_xmin, restart_lsn from pg_catalog.pg_replication_slots where slot_name = 'otherdb_slot';

select count(*) from performance_schema.setup_instruments where name like [wait/synch/rwlock/%];

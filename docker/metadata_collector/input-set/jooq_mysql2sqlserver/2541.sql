update performance_schema.setup_instruments set ENABLED = 'NO';
update performance_schema.setup_instruments set TIMED = 'YES';
update performance_schema.setup_instruments set ENABLED = 'YES' where NAME in ('wait/io/file/sql/FRM', 'thread/sql/Connection', 'wait/synch/cond/sql/COND_mdl', 'wait/synch/rwlock/sql/LOCK_sys_init_connect', 'wait/synch/mutex/sql/LOCK_mdl');
update performance_schema.setup_consumers set ENABLED = 'YES' where NAME = 'events_waits_history';

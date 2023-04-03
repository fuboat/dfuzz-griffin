update performance_schema.setup_instruments set enabled = 'YES' where (name like 'wait/synch/mutex/%' or name like 'wait/synch/rwlock/%');
update performance_schema.setup_consumers set enabled = 'YES';
truncate table performance_schema.events_waits_history_long;
truncate table performance_schema.events_waits_history;
truncate table performance_schema.events_waits_current;
update performance_schema.setup_instruments set enabled = 'YES', timed = 'YES';
update performance_schema.setup_consumers set enabled = 'YES';

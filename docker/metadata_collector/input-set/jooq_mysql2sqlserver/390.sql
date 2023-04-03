select thread_id, event_id from performance_schema.events_waits_current;
update performance_schema.setup_instruments set enabled = 'YES';
update performance_schema.setup_instruments set enabled = 'YES', timed = 'YES';

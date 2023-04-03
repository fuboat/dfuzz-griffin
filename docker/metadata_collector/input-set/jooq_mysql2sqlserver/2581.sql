update performance_schema.setup_instruments set enabled = 'YES' where name like [wait/io/file/myisam/%];
update performance_schema.setup_consumers set enabled = 'YES';
truncate table performance_schema.events_waits_history_long;

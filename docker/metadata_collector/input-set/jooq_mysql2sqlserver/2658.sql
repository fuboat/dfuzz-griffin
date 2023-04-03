update performance_schema.setup_consumers set enabled = 'YES';
update performance_schema.setup_instruments set enabled = 'YES' where name like [wait/synch/mutex/mysys/THR_LOCK_myisam];
truncate table performance_schema.events_waits_history;
truncate table performance_schema.events_waits_history_long;
select count(*) from performance_schema.threads where name like [thread/sql/OneConnection];
select event_name, operation, left(source, charindex([:], source)) short_source from performance_schema.events_waits_current;
select event_name, operation, left(source, charindex([:], source)) short_source from performance_schema.events_waits_history;
select event_name, operation, left(source, charindex([:], source)) short_source from performance_schema.events_waits_history_long;

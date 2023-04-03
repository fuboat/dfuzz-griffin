select * from performance_schema.events_waits_history_long where event_name = 'FOO';
select top 1 * from performance_schema.events_waits_history_long where event_name like 'Wait/Synch/%' order by timer_wait;
select top 1 * from performance_schema.events_waits_history_long where event_name like 'Wait/Synch/%' order by timer_wait desc;

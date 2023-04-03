select * from performance_schema.events_statements_history_long where event_name = 'FOO';
select top 1 * from performance_schema.events_statements_history_long where event_name like 'statement/%' order by timer_wait;
select top 1 * from performance_schema.events_statements_history_long where event_name like 'statement/%' order by timer_wait desc;

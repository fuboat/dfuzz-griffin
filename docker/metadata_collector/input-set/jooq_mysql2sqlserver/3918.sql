select count(*) from performance_schema.setup_instruments where name like [statement/%];
select count(*) from performance_schema.events_statements_history;
select count(*) from performance_schema.events_statements_history_long;
select count(*) from performance_schema.events_statements_summary_global_by_event_name;

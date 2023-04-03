select count(*) from performance_schema.setup_instruments where name like [stage/%];
select count(*) from performance_schema.events_stages_history;
select count(*) from performance_schema.events_stages_history_long;
select count(*) from performance_schema.events_stages_summary_global_by_event_name;

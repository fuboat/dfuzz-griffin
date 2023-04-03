select * from performance_schema.events_waits_summary_by_thread_by_event_name where (event_name like [wait/%] and count_star > 0);
select * from performance_schema.events_waits_summary_by_user_by_event_name where (event_name like [wait/%] and count_star > 0);
select * from performance_schema.events_waits_summary_by_host_by_event_name where (event_name like [wait/%] and count_star > 0);
select * from performance_schema.events_waits_summary_by_account_by_event_name where (event_name like [wait/%] and count_star > 0);

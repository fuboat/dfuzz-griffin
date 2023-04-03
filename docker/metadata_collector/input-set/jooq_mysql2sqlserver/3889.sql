select * from performance_schema.events_transactions_summary_by_thread_by_event_name where count_star > 0;
select * from performance_schema.events_transactions_summary_by_user_by_event_name where count_star > 0;
select * from performance_schema.events_transactions_summary_by_host_by_event_name where count_star > 0;
select * from performance_schema.events_transactions_summary_by_account_by_event_name where count_star > 0;

select * from performance_schema.events_waits_summary_by_instance where event_name = 'FOO';
select top 1 * from performance_schema.events_waits_summary_by_instance order by count_star;
select top 1 * from performance_schema.events_waits_summary_by_instance order by count_star desc;
select top 1 * from performance_schema.events_waits_summary_by_instance where min_timer_wait > 0 order by count_star;
select top 1 * from performance_schema.events_waits_summary_by_instance where min_timer_wait > 0 order by count_star desc;

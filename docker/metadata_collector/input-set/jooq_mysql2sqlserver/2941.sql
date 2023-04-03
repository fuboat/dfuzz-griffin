select * from performance_schema.events_waits_current where (TIMER_END - TIMER_START) <> TIMER_WAIT;
select * from performance_schema.events_waits_history where SPINS <> null;
select * from performance_schema.events_waits_current where (THREAD_ID in (select top 9223372036854775807 THREAD_ID from performance_schema.processlist order by THREAD_ID) and TIMER_END = 0 and TIMER_WAIT <> null) order by EVENT_ID;

select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from performance_schema.events_transactions_current where THREAD_ID = @tid;

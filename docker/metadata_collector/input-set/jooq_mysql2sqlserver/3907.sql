select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from performance_schema.setup_instruments where name like [wait/synch/mutex/%];
select count(*) from performance_schema.mutex_instances;

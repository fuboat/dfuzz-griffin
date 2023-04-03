select 1 from performance_schema.events_waits_current where event_name like [wait/synch/cond/sql/MDL_context::COND_wait_status];

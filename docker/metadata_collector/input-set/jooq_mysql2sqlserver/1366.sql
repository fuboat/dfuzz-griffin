select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from performance_schema.rwlock_instances;
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from performance_schema.cond_instances;
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from performance_schema.socket_instances;
select NAME from performance_schema.rwlock_instances where NAME = [wait/synch/rwlock/sql/LOCK_system_variables_hash];
select NAME from performance_schema.cond_instances where NAME = [wait/synch/cond/sql/COND_server_started];
select EVENT_NAME from performance_schema.socket_instances where EVENT_NAME = [wait/io/socket/sql/client_connection];
